import 'package:flutter/widgets.dart';

/// [base] plus the system bar insets (Android 3-button navigation bar,
/// gesture bar, landscape side bars).
///
/// Use for scroll views that set their own padding: an explicit `padding`
/// turns off ListView's automatic safe-area padding, so without this the
/// last items end up hidden behind the navigation bar.
EdgeInsets withSystemInsets(BuildContext context, EdgeInsets base) {
  final insets = MediaQuery.paddingOf(context);
  return base +
      EdgeInsets.only(
        left: insets.left,
        right: insets.right,
        bottom: insets.bottom,
      );
}
