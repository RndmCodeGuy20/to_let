import 'package:flutter/material.dart';
import 'package:to_let/design_system/material/theme_context.dart';

class PropertyNotesSection extends StatelessWidget {
  final String? notes;

  const PropertyNotesSection({super.key, required this.notes});

  @override
  Widget build(BuildContext context) {
    if (notes == null || notes!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Notes',
          style: TextStyle(
            fontFamily: 'gilroy',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: context.tokens.text.primary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: context.tokens.surface.high,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.tokens.border.subtle, width: 1),
          ),
          child: Text(
            notes!,
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: context.tokens.text.secondary,
            ),
          ),
        ),
      ],
    );
  }
}
