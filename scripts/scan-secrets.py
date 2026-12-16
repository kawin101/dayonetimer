#!/usr/bin/env python3
"""Look for API keys, tokens, passwords and secret files.

Usage:
  scripts/scan-secrets.py                  files git would commit, and the git history
  scripts/scan-secrets.py app.apk app.ipa  the contents of built apps

Exits with 1 if something is found. Values are never printed.
False alarm? Add the comment "secret-scan:allow" on the same line.
"""
import os
import re
import subprocess
import sys
import zipfile

KEYS = {
    "Google API key": rb"AIza[0-9A-Za-z_-]{35}",
    "Google OAuth token": rb"ya29\.[0-9A-Za-z_-]{20,}|\b1//0[0-9A-Za-z_-]{30,}",
    "AWS access key": rb"\bAKIA[0-9A-Z]{16}\b",
    "GitHub token": rb"\bgh[pousr]_[0-9A-Za-z]{36,}|\bgithub_pat_[0-9A-Za-z_]{50,}",
    "Slack token": rb"\bxox[abprs]-[0-9A-Za-z-]{20,}",
    "Stripe key": rb"\b[sr]k_live_[0-9A-Za-z]{20,}",
    "AI service key": rb"\bsk-(?:ant-|proj-)?[0-9A-Za-z_-]{32,}",
    "JWT": rb"\beyJ[0-9A-Za-z_-]{10,}\.eyJ[0-9A-Za-z_-]{10,}\.[0-9A-Za-z_-]{10,}",
    "Private key": rb"-----BEGIN [A-Z ]*PRIVATE KEY-----",
}
KEYS = {name: re.compile(pattern) for name, pattern in KEYS.items()}

# name = value, such as API_KEY=abc123 or "password": "abc123"
ASSIGNED = re.compile(
    rb"(?i)(?:password|passwd|secret|api_?key|access_?key|private_?key|[a-z]_token|auth_?token|access_?token)"
    rb"[\"']?\s*[:=]\s*[\"']?([^\s\"',;]{8,})"
)
# Values read from somewhere else are fine.
REFERENCE = re.compile(rb"^[$<(]|getenv|environ|Environment|[pP]roperties|^String\b|^\w+\(")

SECRET_FILE = re.compile(
    r"(?i)(^|/)(\.env(\..+)?|key\.properties|google-services\.json|GoogleService-Info\.plist"
    r"|[^/]*service-?account[^/]*\.json|[^/]+\.(jks|keystore|p12|p8|pem|mobileprovision))$"
)


def is_secret_file(path):
    return bool(SECRET_FILE.search(path)) and not path.endswith(".env.example")


def check_line(line):
    if b"secret-scan:allow" in line:
        return None
    for name, pattern in KEYS.items():
        if pattern.search(line):
            return name
    for match in ASSIGNED.finditer(line):
        if not REFERENCE.search(match.group(1)):
            return "Password or key value"
    return None


def git(*args):
    return subprocess.run(["git", *args], check=True, stdout=subprocess.PIPE).stdout


def scan_files():
    """Tracked files, plus new files that are not ignored."""
    for raw in git("ls-files", "-z", "-co", "--exclude-standard").split(b"\0"):
        path = raw.decode()
        if not path:
            continue
        if is_secret_file(path):
            yield f"{path}: secret file"
        try:
            with open(path, "rb") as file:
                data = file.read()
        except (FileNotFoundError, IsADirectoryError):
            continue
        for number, line in enumerate(data.splitlines(), 1):
            found = check_line(line)
            if found:
                yield f"{path}:{number}: {found}"


def scan_history():
    """Every line ever added, because deleted secrets stay in the history."""
    log = git("-c", "core.quotePath=false", "log", "HEAD", "--branches", "--remotes", "--tags",
              "-m", "-p", "-U0", "--text", "--no-color", "--no-ext-diff", "--no-renames",
              "--src-prefix=a/", "--dst-prefix=b/", "--format=%x00%h")
    commit = path = ""
    for line in log.split(b"\n"):
        if line.startswith(b"\0"):
            commit = line[1:].decode()
        elif line.startswith(b"diff --git "):
            path = line.decode(errors="replace").rpartition(" b/")[2].strip('"')
            if is_secret_file(path):
                yield f"commit {commit}, {path}: secret file"
        elif line.startswith(b"+") and not line.startswith(b"+++ "):
            found = check_line(line[1:])
            if found:
                yield f"commit {commit}, {path}: {found}"


def scan_app(app):
    with zipfile.ZipFile(app) as archive:
        for path in archive.namelist():
            if is_secret_file(path):
                yield f"{app}, {path}: secret file"
            data = archive.read(path)
            for name, pattern in KEYS.items():
                if pattern.search(data):
                    yield f"{app}, {path}: {name}"


def main():
    apps = sys.argv[1:]
    if apps:
        found = [item for app in apps for item in scan_app(app)]
    else:
        root = git("rev-parse", "--show-toplevel").decode().strip()
        os.chdir(root)
        found = [*scan_files(), *scan_history()]
    found = list(dict.fromkeys(found))
    if found:
        print("Possible secrets found:", file=sys.stderr)
        for item in found:
            print(f"  {item}", file=sys.stderr)
        sys.exit(1)
    print("No secrets found in " + (", ".join(apps) if apps else "files or git history"))


if __name__ == "__main__":
    main()
