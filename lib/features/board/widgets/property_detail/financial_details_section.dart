import 'package:flutter/material.dart';
import 'package:to_let/core/utils/app_logger.dart';
import 'package:to_let/design_system/material/theme_context.dart';
import 'financial_details_model.dart';

class FinancialDetailsSection extends StatelessWidget {
  final FinancialDetails? financialDetails;
  final Color statusColor;

  const FinancialDetailsSection({
    super.key,
    required this.financialDetails,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    final details = financialDetails ?? const FinancialDetails();

    AppLogger.debug(
      'Rendering FinancialDetailsSection with: ${details.rent}, '
      '${details.deposit}, ${details.maintenance}, ${details.miscellaneous}',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Financial Details',
          style: TextStyle(
            fontFamily: 'gilroy',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: context.tokens.text.primary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: context.tokens.border.subtle, width: 1.5),
            borderRadius: BorderRadius.circular(14),
            color: context.tokens.surface.high,
          ),
          child: Column(
            children: [
              _buildRow(
                context,
                'Rent',
                '₹${details.rent.toStringAsFixed(0)}',
                isFirst: true,
              ),
              _buildRow(
                context,
                'Deposit',
                '₹${details.deposit.toStringAsFixed(0)}',
              ),
              _buildRow(
                context,
                'Maintenance',
                '₹${details.maintenance.toStringAsFixed(0)}',
              ),
              _buildRow(
                context,
                'Miscellaneous',
                '₹${details.miscellaneous.toStringAsFixed(0)}',
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRow(
    BuildContext context,
    String label,
    String value, {
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: !isLast
            ? Border(
                bottom: BorderSide(
                  color: context.tokens.border.subtle,
                  width: 1,
                ),
              )
            : null,
        borderRadius: isFirst
            ? const BorderRadius.vertical(top: Radius.circular(14))
            : isLast
            ? const BorderRadius.vertical(bottom: Radius.circular(14))
            : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'gilroy',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: context.tokens.text.secondary,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'gilroy',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: context.tokens.text.primary,
            ),
          ),
        ],
      ),
    );
  }
}
