import 'package:flutter/material.dart';
import 'package:to_let/design_system/material/theme_context.dart';
import '../../../../core/entities/property.dart';

class EditNotesBottomSheet extends StatefulWidget {
  final Property property;
  final Color statusColor;
  final Function(Property) onSave;

  const EditNotesBottomSheet({
    super.key,
    required this.property,
    required this.statusColor,
    required this.onSave,
  });

  @override
  State<EditNotesBottomSheet> createState() => _EditNotesBottomSheetState();
}

class _EditNotesBottomSheetState extends State<EditNotesBottomSheet> {
  late TextEditingController _notesController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController(text: widget.property.notes ?? '');
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _handleSave() {
    final updatedProperty = widget.property.copyWith(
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
            Row(
              children: [
                Icon(Icons.note_rounded, color: widget.statusColor, size: 28),
                const SizedBox(width: 12),
                Text(
                  'Edit Notes',
                  style: TextStyle(
                    fontFamily: 'gilroy',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: context.tokens.text.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Notes field
            TextFormField(
              controller: _notesController,
              maxLines: 8,
              autofocus: true,
              style: TextStyle(
                fontFamily: 'gilroy',
                fontSize: 15,
                color: context.tokens.text.primary,
              ),
              decoration: InputDecoration(
                hintText: 'Add notes about this property...',
                hintStyle: TextStyle(color: context.tokens.text.tertiary),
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
                'Save Notes',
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
    );
  }
}
