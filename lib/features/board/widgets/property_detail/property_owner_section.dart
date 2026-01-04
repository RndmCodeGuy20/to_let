import 'package:flutter/material.dart';
import 'package:to_let/design_system/material/theme_context.dart';

class PropertyOwnerSection extends StatelessWidget {
  final String? ownerName;
  final String? ownerPhone;
  final VoidCallback? onPhoneTap;

  const PropertyOwnerSection({
    super.key,
    required this.ownerName,
    required this.ownerPhone,
    this.onPhoneTap,
  });

  @override
  Widget build(BuildContext context) {
    if (ownerName == null && ownerPhone == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Owner Information',
          style: TextStyle(
            fontFamily: 'gilroy',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: context.tokens.text.primary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: context.tokens.surface.high,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.tokens.border.subtle, width: 1),
          ),
          child: Column(
            children: [
              if (ownerName != null)
                Row(
                  children: [
                    Icon(
                      Icons.person_rounded,
                      size: 20,
                      color: context.tokens.text.tertiary,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      ownerName!,
                      style: TextStyle(
                        fontFamily: 'gilroy',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: context.tokens.text.primary,
                      ),
                    ),
                  ],
                ),
              if (ownerName != null && ownerPhone != null)
                const SizedBox(height: 12),
              if (ownerPhone != null)
                GestureDetector(
                  onTap: onPhoneTap,
                  child: Row(
                    children: [
                      Icon(
                        Icons.phone_rounded,
                        size: 20,
                        color: context.tokens.text.tertiary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        ownerPhone!,
                        style: TextStyle(
                          fontFamily: 'gilroy',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: context.tokens.text.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
