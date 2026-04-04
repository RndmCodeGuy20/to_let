import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_let/design_system/primitives/color_scale.dart';
import '../app/cubit/theme_cubit.dart';
import 'app_theme.dart';

class ThemePreviewPage extends StatelessWidget {
  const ThemePreviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final tokens = state.tokens;

        return Scaffold(
          backgroundColor: tokens.surface.lowest,
          appBar: AppBar(
            title: Text(
              'Design System Preview',
              style: TextStyle(color: tokens.text.primary),
            ),
            backgroundColor: tokens.surface.base,
            elevation: 0,
            actions: [
              IconButton(
                icon: Icon(
                  state.mode == AppThemeMode.dark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                  color: tokens.text.primary,
                ),
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('Surfaces', tokens),
                _surfacesSection(tokens),
                const SizedBox(height: 24),

                _sectionTitle('Text Styles', tokens),
                _textSection(tokens),
                const SizedBox(height: 24),

                _sectionTitle('Borders', tokens),
                _bordersSection(tokens),
                const SizedBox(height: 24),

                _sectionTitle('Primary (Brand)', tokens),
                _colorScaleSection(DesignSystem.primary, tokens),
                const SizedBox(height: 24),

                _sectionTitle('Success', tokens),
                _colorScaleSection(DesignSystem.success, tokens),
                const SizedBox(height: 24),

                _sectionTitle('Warning', tokens),
                _colorScaleSection(DesignSystem.warning, tokens),
                const SizedBox(height: 24),

                _sectionTitle('Error', tokens),
                _colorScaleSection(DesignSystem.error, tokens),
                const SizedBox(height: 24),

                _sectionTitle('Info', tokens),
                _colorScaleSection(DesignSystem.info, tokens),
                const SizedBox(height: 24),

                _sectionTitle('Interactive Examples', tokens),
                _interactiveExamples(context, tokens),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Sections
  // ---------------------------------------------------------------------------

  Widget _surfacesSection(DSTokens tokens) {
    return _grid([
      _surfaceTile('Lowest', tokens.surface.lowest, tokens),
      _surfaceTile('Low', tokens.surface.low, tokens),
      _surfaceTile('Base', tokens.surface.base, tokens),
      _surfaceTile('High', tokens.surface.high, tokens),
      _surfaceTile('Highest', tokens.surface.highest, tokens),
      _surfaceTile('Inverse', tokens.surface.inverse, tokens),
    ]);
  }

  Widget _textSection(DSTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _textRow('Primary', tokens.text.primary, tokens),
        _textRow('Secondary', tokens.text.secondary, tokens),
        _textRow('Tertiary', tokens.text.tertiary, tokens),
        _textRow('Disabled', tokens.text.disabled, tokens),
        _textRow(
          'Inverse',
          tokens.text.inverse,
          tokens,
          background: tokens.surface.inverse,
        ),
        _textRow('Brand', tokens.text.brand, tokens),
      ],
    );
  }

  Widget _bordersSection(DSTokens tokens) {
    return _grid([
      _borderTile('Subtle', tokens.border.subtle, tokens),
      _borderTile('Default', tokens.border.default_, tokens),
      _borderTile('Strong', tokens.border.strong, tokens),
    ]);
  }

  Widget _colorScaleSection(DSColorScale scale, DSTokens tokens) {
    return _grid([
      _colorTile('50', scale.shade50, Colors.black),
      _colorTile('100', scale.shade100, Colors.black),
      _colorTile('200', scale.shade200, Colors.black),
      _colorTile('300', scale.shade300, Colors.black),
      _colorTile('400', scale.shade400, Colors.black87),
      _colorTile('500', scale.shade500, Colors.white),
      _colorTile('600', scale.shade600, Colors.white),
      _colorTile('700', scale.shade700, Colors.white),
      _colorTile('800', scale.shade800, Colors.white),
      _colorTile('900', scale.shade900, Colors.white),
    ]);
  }

  Widget _interactiveExamples(BuildContext context, DSTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Primary button
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: DesignSystem.primary.shade500,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {},
          child: const Text('Primary Button'),
        ),

        const SizedBox(height: 12),

        // Success banner
        _colorBanner(
          icon: Icons.check_circle,
          text: 'Success! Your changes have been saved.',
          color: DesignSystem.success.shade500,
          backgroundColor: DesignSystem.success.shade50,
        ),

        const SizedBox(height: 12),

        // Warning banner
        _colorBanner(
          icon: Icons.warning,
          text: 'Warning: This action cannot be undone.',
          color: DesignSystem.warning.shade600,
          backgroundColor: DesignSystem.warning.shade50,
        ),

        const SizedBox(height: 12),

        // Error banner
        _colorBanner(
          icon: Icons.error,
          text: 'Error: Failed to connect to server.',
          color: DesignSystem.error.shade600,
          backgroundColor: DesignSystem.error.shade50,
        ),

        const SizedBox(height: 12),

        // Card example
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: tokens.surface.base,
            border: Border.all(color: tokens.border.default_),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Card Title',
                style: TextStyle(
                  color: tokens.text.primary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'This is a card with primary text and a description in secondary text.',
                style: TextStyle(color: tokens.text.secondary, fontSize: 14),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: tokens.text.secondary,
                        side: BorderSide(color: tokens.border.default_),
                      ),
                      onPressed: () {},
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: DesignSystem.primary.shade500,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {},
                      child: const Text('Confirm'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // UI Helpers
  // ---------------------------------------------------------------------------

  Widget _sectionTitle(String title, DSTokens tokens) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: tokens.text.primary,
        ),
      ),
    );
  }

  Widget _grid(List<Widget> children) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      childAspectRatio: 1.5,
      physics: const NeverScrollableScrollPhysics(),
      children: children,
    );
  }

  Widget _surfaceTile(String label, Color color, DSTokens tokens) {
    // Use contrasting text color based on surface
    final textColor = label == 'Inverse'
        ? tokens.text.inverse
        : tokens.text.primary;

    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tokens.border.subtle),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            _colorToHex(color),
            style: TextStyle(
              color: textColor.withValues(alpha: 0.7),
              fontSize: 10,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  Widget _textRow(
    String label,
    Color color,
    DSTokens tokens, {
    Color? background,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background ?? tokens.surface.base,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: tokens.border.subtle),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label text style',
            style: TextStyle(color: color, fontSize: 16),
          ),
          Text(
            _colorToHex(color),
            style: TextStyle(
              color: color.withValues(alpha: 0.7),
              fontSize: 12,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  Widget _borderTile(String label, Color borderColor, DSTokens tokens) {
    return Container(
      decoration: BoxDecoration(
        color: tokens.surface.base,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 3),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              color: tokens.text.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _colorToHex(borderColor),
            style: TextStyle(
              color: tokens.text.secondary,
              fontSize: 10,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorTile(String label, Color bg, Color fg) {
    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            _colorToHex(bg),
            style: TextStyle(
              color: fg.withValues(alpha: 0.7),
              fontSize: 9,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorBanner({
    required IconData icon,
    required String text,
    required Color color,
    required Color backgroundColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';
  }
}
