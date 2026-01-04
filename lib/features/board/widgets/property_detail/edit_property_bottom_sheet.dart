import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:to_let/design_system/material/theme_context.dart';
import '../../../../core/entities/property.dart';
import 'financial_details_model.dart';

class EditPropertyBottomSheet extends StatefulWidget {
  final Property property;
  final Color statusColor;
  final Function(Property) onSave;

  const EditPropertyBottomSheet({
    super.key,
    required this.property,
    required this.statusColor,
    required this.onSave,
  });

  @override
  State<EditPropertyBottomSheet> createState() =>
      _EditPropertyBottomSheetState();
}

class _EditPropertyBottomSheetState extends State<EditPropertyBottomSheet> {
  late TextEditingController _titleController;
  late TextEditingController _ownerNameController;
  late TextEditingController _ownerPhoneController;
  late TextEditingController _rentController;
  late TextEditingController _depositController;
  late TextEditingController _maintenanceController;
  late TextEditingController _miscController;
  late TextEditingController _notesController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final financialDetails =
        FinancialDetails.fromJsonString(widget.property.financialDetails) ??
        const FinancialDetails();

    _titleController = TextEditingController(text: widget.property.title ?? '');
    _ownerNameController = TextEditingController(
      text: widget.property.ownerName ?? '',
    );
    _ownerPhoneController = TextEditingController(
      text: widget.property.ownerPhone ?? '',
    );
    _rentController = TextEditingController(
      text: financialDetails.rent.toStringAsFixed(0),
    );
    _depositController = TextEditingController(
      text: financialDetails.deposit.toStringAsFixed(0),
    );
    _maintenanceController = TextEditingController(
      text: financialDetails.maintenance.toStringAsFixed(0),
    );
    _miscController = TextEditingController(
      text: financialDetails.miscellaneous.toStringAsFixed(0),
    );
    _notesController = TextEditingController(text: widget.property.notes ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _ownerNameController.dispose();
    _ownerPhoneController.dispose();
    _rentController.dispose();
    _depositController.dispose();
    _maintenanceController.dispose();
    _miscController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (!_formKey.currentState!.validate()) return;

    final financialDetails = FinancialDetails(
      rent: double.tryParse(_rentController.text) ?? 0,
      deposit: double.tryParse(_depositController.text) ?? 0,
      maintenance: double.tryParse(_maintenanceController.text) ?? 0,
      miscellaneous: double.tryParse(_miscController.text) ?? 0,
    );

    final updatedProperty = widget.property.copyWith(
      title: _titleController.text.isEmpty ? null : _titleController.text,
      ownerName: _ownerNameController.text.isEmpty
          ? null
          : _ownerNameController.text,
      ownerPhone: _ownerPhoneController.text.isEmpty
          ? null
          : _ownerPhoneController.text,
      financialDetails: financialDetails.toJsonString(),
      notes: _notesController.text.isEmpty ? null : _notesController.text,
    );

    widget.onSave(updatedProperty);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.tokens.surface.base,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 8,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: context.tokens.border.subtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Title
              Text(
                'Edit Property',
                style: TextStyle(
                  fontFamily: 'gilroy',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: context.tokens.text.primary,
                ),
              ),
              const SizedBox(height: 24),

              // Title field
              _buildTextField(
                controller: _titleController,
                label: 'Property Title',
                icon: Icons.home_rounded,
              ),
              const SizedBox(height: 16),

              // Owner info section
              Text(
                'Owner Information',
                style: TextStyle(
                  fontFamily: 'gilroy',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: context.tokens.text.secondary,
                ),
              ),
              const SizedBox(height: 12),

              _buildTextField(
                controller: _ownerNameController,
                label: 'Owner Name',
                icon: Icons.person_rounded,
              ),
              const SizedBox(height: 12),

              _buildTextField(
                controller: _ownerPhoneController,
                label: 'Owner Phone',
                icon: Icons.phone_rounded,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 24),

              // Financial details section
              Text(
                'Financial Details',
                style: TextStyle(
                  fontFamily: 'gilroy',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: context.tokens.text.secondary,
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _rentController,
                      label: 'Rent',
                      icon: Icons.currency_rupee,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _depositController,
                      label: 'Deposit',
                      icon: Icons.currency_rupee,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _maintenanceController,
                      label: 'Maintenance',
                      icon: Icons.currency_rupee,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _miscController,
                      label: 'Miscellaneous',
                      icon: Icons.currency_rupee,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Notes section
              Text(
                'Notes',
                style: TextStyle(
                  fontFamily: 'gilroy',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: context.tokens.text.secondary,
                ),
              ),
              const SizedBox(height: 12),

              _buildTextField(
                controller: _notesController,
                label: 'Notes',
                icon: Icons.note_rounded,
                maxLines: 4,
              ),
              const SizedBox(height: 24),

              // Save button
              ElevatedButton(
                onPressed: _handleSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.statusColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Save Changes',
                  style: TextStyle(
                    fontFamily: 'gilroy',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: TextStyle(
        fontFamily: 'gilroy',
        fontSize: 15,
        color: context.tokens.text.primary,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: context.tokens.text.tertiary),
        prefixIcon: Icon(icon, color: context.tokens.text.tertiary),
        filled: true,
        fillColor: context.tokens.surface.high,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.tokens.border.subtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.tokens.border.subtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: widget.statusColor, width: 2),
        ),
      ),
    );
  }
}
