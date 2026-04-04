import 'package:flutter/material.dart';

class AppAnimations {
  AppAnimations._();

  // ── Durations
  static const instant  = Duration(milliseconds: 80);
  static const fast     = Duration(milliseconds: 160);
  static const normal   = Duration(milliseconds: 260);
  static const slow     = Duration(milliseconds: 400);
  static const dramatic = Duration(milliseconds: 600);

  // ── Curves
  static const snap    = Curves.easeOutCubic;
  static const spring  = Curves.elasticOut;
  static const settle  = Curves.easeInOutCubic;
  static const reveal  = Curves.easeOutQuart;
  static const retract = Curves.easeInQuart;

  // ── Page transition: fade + subtle upward slide
  static Widget fadeSlideIn({
    required Widget child,
    required Animation<double> animation,
    Offset begin = const Offset(0, 0.03),
  }) =>
      FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: snap),
        child: SlideTransition(
          position: Tween(begin: begin, end: Offset.zero)
              .animate(CurvedAnimation(parent: animation, curve: snap)),
          child: child,
        ),
      );

  // ── Staggered list item — wrap each item with index * 40ms offset
  static Widget staggeredItem({
    required Widget child,
    required int index,
    required AnimationController controller,
  }) {
    final delay = index * 0.05;
    final animation = CurvedAnimation(
      parent: controller,
      curve: Interval(
        delay.clamp(0.0, 0.8),
        (delay + 0.4).clamp(0.0, 1.0),
        curve: snap,
      ),
    );
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.04), end: Offset.zero)
            .animate(animation),
        child: child,
      ),
    );
  }
}
