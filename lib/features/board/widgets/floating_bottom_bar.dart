import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_let/design_system/components/app_toast.dart';
import 'package:to_let/design_system/material/theme_context.dart';
import '../../../app/router.dart';

/// A modular floating bottom bar with two island sections
class FloatingBottomBar extends StatelessWidget {
  const FloatingBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left island - Navigation buttons
          _buildIsland(
            context,
            children: [
              _buildIconButton(
                context,
                icon: Icons.home_rounded,
                onTap: () {
                  // Already on home/board page
                },
                isActive: true,
              ),
              const SizedBox(width: 4),
              _buildIconButton(
                context,
                icon: Icons.map_rounded,
                onTap: () {
                  AppToast.info(context, message: 'Map view coming soon');
                },
              ),
              const SizedBox(width: 4),
              _buildIconButton(
                context,
                icon: Icons.settings_rounded,
                onTap: () {
                  AppToast.info(context, message: 'Settings coming soon');
                },
              ),
            ],
          ),

          // Right island - Add property button
          _buildIsland(
            context,
            children: [
              _buildIconButton(
                context,
                icon: Icons.add_a_photo_rounded,
                onTap: () {
                  context.push(AppRoutes.capture.path);
                },
                isPrimary: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIsland(BuildContext context, {required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: context.tokens.surface.base,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: context.tokens.border.subtle, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: context.tokens.surface.inverse.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: context.tokens.surface.inverse.withValues(alpha: 0.04),
            blurRadius: 40,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    );
  }

  Widget _buildIconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
    bool isActive = false,
    bool isPrimary = false,
  }) {
    final backgroundColor = isPrimary
        ? context.tokens.text.brand
        : isActive
        ? context.tokens.text.brand.withValues(alpha: 0.1)
        : Colors.transparent;

    final iconColor = isPrimary
        ? context.tokens.text.inverse
        : isActive
        ? context.tokens.text.brand
        : context.tokens.text.secondary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, size: 24, color: iconColor),
        ),
      ),
    );
  }
}
