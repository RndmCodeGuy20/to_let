import 'dart:ui';

import 'package:flutter/material.dart';

void showModalBottomSheetNative(BuildContext context, Widget child) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    transitionAnimationController: AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: Navigator.of(context),
    ),
    builder: (BuildContext context) {
      return TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (context, animationValue, child) {
          // Multiple layered animations
          final slideOffset = Tween<double>(
            begin: 300,
            end: 0,
          ).transform(Curves.easeOutBack.transform(animationValue));
          final scaleValue = Tween<double>(
            begin: 0.9,
            end: 1.0,
          ).transform(Curves.elasticOut.transform(animationValue));
          final fadeValue = Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).transform(Curves.easeOut.transform(animationValue));
          final blurValue = Tween<double>(
            begin: 8.0,
            end: 0.0,
          ).transform(Curves.easeOutQuart.transform(animationValue));

          return AnimatedPadding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
            child: Transform.translate(
              offset: Offset(0, slideOffset),
              child: Transform.scale(
                scale: scaleValue,
                alignment: Alignment.bottomCenter,
                child: Opacity(
                  opacity: fadeValue,
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(
                      sigmaX: blurValue,
                      sigmaY: blurValue,
                    ),
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeInOut,
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            // BoxShadow(
                            //   color: Colors.black.withValues(alpha: 0.3 * fadeValue),
                            //   blurRadius: 20 * fadeValue,
                            //   offset: Offset(0, -5 * fadeValue),
                            // ),
                          ],
                        ),
                        child: child,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        child: child,
      );
    },
  );
}
