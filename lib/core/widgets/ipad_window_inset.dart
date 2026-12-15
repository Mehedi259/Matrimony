import 'dart:io' show Platform;

import 'package:flutter/widgets.dart';

/// On iPad (iPadOS 26+) this iPhone app runs in a window whose close /
/// minimise / resize buttons sit over the top-left corner of the app. Back
/// buttons drawn there could not be tapped. Push the app's top safe area down
/// so every AppBar and SafeArea clears those window controls.
class IPadWindowInset extends StatelessWidget {
  const IPadWindowInset({super.key, required this.child});

  final Widget child;

  static const double _extraTop = 36;

  static bool _isIPad(BuildContext context) {
    if (!Platform.isIOS) return false;
    final display = View.of(context).display;
    final shortest = display.size.shortestSide / display.devicePixelRatio;
    return shortest >= 600;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isIPad(context)) return child;
    final mq = MediaQuery.of(context);
    return MediaQuery(
      data: mq.copyWith(
        padding: mq.padding.copyWith(top: mq.padding.top + _extraTop),
        viewPadding: mq.viewPadding.copyWith(top: mq.viewPadding.top + _extraTop),
      ),
      child: child,
    );
  }
}
