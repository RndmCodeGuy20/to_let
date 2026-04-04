import 'package:flutter/material.dart';

/// Toast type enumeration
enum ToastType { success, error, warning, info, neutral }

/// Configuration for toast appearance
class _ToastConfig {
  final Color backgroundColor;
  final Color iconColor;
  final IconData icon;

  const _ToastConfig({
    required this.backgroundColor,
    required this.iconColor,
    required this.icon,
  });

  factory _ToastConfig.fromType(ToastType type) {
    switch (type) {
      case ToastType.success:
        return const _ToastConfig(
          backgroundColor: Color(0xFF10B981),
          iconColor: Colors.white,
          icon: Icons.check_circle_rounded,
        );
      case ToastType.error:
        return const _ToastConfig(
          backgroundColor: Color(0xFFEF4444),
          iconColor: Colors.white,
          icon: Icons.error_rounded,
        );
      case ToastType.warning:
        return const _ToastConfig(
          backgroundColor: Color(0xFFF59E0B),
          iconColor: Colors.white,
          icon: Icons.warning_rounded,
        );
      case ToastType.info:
        return const _ToastConfig(
          backgroundColor: Color(0xFF3B82F6),
          iconColor: Colors.white,
          icon: Icons.info_rounded,
        );
      case ToastType.neutral:
        return const _ToastConfig(
          backgroundColor: Color(0xFF64748B),
          iconColor: Colors.white,
          icon: Icons.notifications_rounded,
        );
    }
  }
}

/// Modern, modular toast notification component
///
/// Features:
/// - Opacity for modern glass-morphism effect
/// - Icons for better visual communication
/// - Clean typography using Gilroy font
/// - Minimal design with proper spacing
/// - Floating behavior for better UX
class AppToast {
  AppToast._();

  /// Show a toast notification
  ///
  /// [context] - Build context for showing the toast
  /// [message] - Message to display
  /// [type] - Type of toast (success, error, warning, info, neutral)
  /// [duration] - How long to show the toast (default: 3 seconds)
  /// [customColor] - Optional custom background color (overrides type color)
  /// [customIcon] - Optional custom icon (overrides type icon)
  static void show(
    BuildContext context, {
    required String message,
    ToastType type = ToastType.neutral,
    Duration duration = const Duration(seconds: 3),
    Color? customColor,
    IconData? customIcon,
  }) {
    final config = _ToastConfig.fromType(type);
    final backgroundColor = customColor ?? config.backgroundColor;
    final icon = customIcon ?? config.icon;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            // Icon with opacity
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            // Message text
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  fontFamily: 'gilroy',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor.withValues(alpha: 0.95),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
        elevation: 4,
        duration: duration,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  /// Show a success toast
  static void success(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context,
      message: message,
      type: ToastType.success,
      duration: duration,
    );
  }

  /// Show an error toast
  static void error(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 4),
  }) {
    show(context, message: message, type: ToastType.error, duration: duration);
  }

  /// Show a warning toast
  static void warning(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context,
      message: message,
      type: ToastType.warning,
      duration: duration,
    );
  }

  /// Show an info toast
  static void info(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(context, message: message, type: ToastType.info, duration: duration);
  }

  /// Show a neutral toast
  static void neutral(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context,
      message: message,
      type: ToastType.neutral,
      duration: duration,
    );
  }
}
