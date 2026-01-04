import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:to_let/design_system/material/theme_context.dart';
import '../../../../design_system/app_theme.dart';
import '../../../../design_system/components/app_toast.dart';
import '../../../../core/repositories/property_repository.dart';
import '../../../../core/entities/property.dart';
import '../../../../core/enums/property_status.dart';
import '../../../board/widgets/property_detail/financial_details_model.dart';
import '../bloc/capture_bloc.dart';
import '../bloc/capture_state.dart';
import '../bloc/capture_event.dart';
import 'package:get_it/get_it.dart';
import 'package:uuid/uuid.dart';

/// Screen to preview captured image and edit extracted data
class CapturePreviewScreen extends StatefulWidget {
  const CapturePreviewScreen({super.key});

  @override
  State<CapturePreviewScreen> createState() => _CapturePreviewScreenState();
}

class _CapturePreviewScreenState extends State<CapturePreviewScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _addressController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _ownerPhoneController = TextEditingController();
  final _rentController = TextEditingController();
  final _notesController = TextEditingController();
  final List<String> _additionalPhotoPaths = [];
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _titleController.dispose();
    _addressController.dispose();
    _ownerNameController.dispose();
    _ownerPhoneController.dispose();
    _rentController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _addAdditionalPhoto() async {
    if (_additionalPhotoPaths.length >= 3) {
      AppToast.warning(context, message: 'Maximum 3 additional photos allowed');
      return;
    }

    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        _additionalPhotoPaths.add(image.path);
      });
    }
  }

  void _removeAdditionalPhoto(int index) {
    setState(() {
      _additionalPhotoPaths.removeAt(index);
    });
  }

  void _populateFromOcr(CaptureOcrCompleted state) {
    // Populate title from property type
    if (state.ocrResult.propertyType != null && _titleController.text.isEmpty) {
      _titleController.text = state.ocrResult.propertyType!;
    }

    // Populate address from captured image location
    if (state.capturedImage.address != null &&
        _addressController.text.isEmpty) {
      _addressController.text = state.capturedImage.address!;
    }

    // Populate owner phone from OCR
    if (state.ocrResult.contactNumber != null &&
        _ownerPhoneController.text.isEmpty) {
      _ownerPhoneController.text = state.ocrResult.contactNumber!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.tokens.surface.high,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: context.tokens.surface.high,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.tokens.text.primary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Property Details',
          style: TextStyle(
            fontFamily: 'gilroy',
            color: context.tokens.text.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.check, color: DesignSystem.success.shade500),
            onPressed: () => _saveProperty(context),
          ),
        ],
      ),
      body: BlocConsumer<CaptureBloc, CaptureState>(
        listener: (context, state) {
          if (state is CaptureOcrCompleted) {
            _populateFromOcr(state);
          }
        },
        builder: (context, state) {
          String? imagePath;
          bool isProcessing = false;

          if (state is CaptureImageCaptured) {
            imagePath = state.capturedImage.imagePath;
          } else if (state is CaptureOcrProcessing) {
            imagePath = state.capturedImage.imagePath;
            isProcessing = true;
          } else if (state is CaptureOcrCompleted) {
            imagePath = state.capturedImage.imagePath;
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Primary image preview
                if (imagePath != null)
                  Stack(
                    children: [
                      Container(
                        height: 250,
                        decoration: BoxDecoration(
                          color: context.tokens.surface.base,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(24),
                            bottomRight: Radius.circular(24),
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(24),
                            bottomRight: Radius.circular(24),
                          ),
                          child: Image.file(
                            File(imagePath),
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      if (isProcessing)
                        Container(
                          height: 250,
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(24),
                              bottomRight: Radius.circular(24),
                            ),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(
                                  color: DesignSystem.primary.shade500,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Extracting information...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontFamily: 'gilroy',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),

                const SizedBox(height: 16),

                // OCR result info
                if (state is CaptureOcrCompleted &&
                    state.ocrResult.extractedText != null)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: DesignSystem.info.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: DesignSystem.info.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: DesignSystem.info.shade600,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Auto-extracted Information',
                                style: TextStyle(
                                  fontFamily: 'gilroy',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: DesignSystem.info.shade900,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Review and edit the details below',
                                style: TextStyle(
                                  fontFamily: 'gilroy',
                                  color: DesignSystem.info.shade700,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                // Additional Photos Section
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Additional Photos',
                            style: TextStyle(
                              fontFamily: 'gilroy',
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: context.tokens.text.primary,
                            ),
                          ),
                          Text(
                            '${_additionalPhotoPaths.length}/3',
                            style: TextStyle(
                              fontFamily: 'gilroy',
                              fontSize: 14,
                              color: context.tokens.text.secondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _additionalPhotoPaths.length + 1,
                          itemBuilder: (context, index) {
                            if (index == _additionalPhotoPaths.length) {
                              // Add photo button
                              return GestureDetector(
                                onTap: _addAdditionalPhoto,
                                child: Container(
                                  width: 100,
                                  margin: const EdgeInsets.only(right: 12),
                                  decoration: BoxDecoration(
                                    color: context.tokens.surface.base,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: context.tokens.border.default_,
                                      width: 1.5,
                                      style: BorderStyle.solid,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.add_photo_alternate_outlined,
                                        color: context.tokens.text.secondary,
                                        size: 32,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Add Photo',
                                        style: TextStyle(
                                          fontFamily: 'gilroy',
                                          fontSize: 12,
                                          color: context.tokens.text.secondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }

                            // Photo thumbnail
                            return Stack(
                              children: [
                                Container(
                                  width: 100,
                                  margin: const EdgeInsets.only(right: 12),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    image: DecorationImage(
                                      image: FileImage(
                                        File(_additionalPhotoPaths[index]),
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 4,
                                  right: 16,
                                  child: GestureDetector(
                                    onTap: () => _removeAdditionalPhoto(index),
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: DesignSystem.error.shade500,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // Form
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildTextField(
                          controller: _titleController,
                          label: 'Property Title',
                          hint: 'e.g., 2BHK Apartment',
                          icon: Icons.home_rounded,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _addressController,
                          label: 'Address',
                          hint: 'Enter property address',
                          icon: Icons.location_on_rounded,
                          maxLines: 2,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _ownerNameController,
                          label: 'Owner Name',
                          hint: 'Enter owner name',
                          icon: Icons.person_rounded,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _ownerPhoneController,
                          label: 'Owner Phone',
                          hint: 'Enter phone number',
                          icon: Icons.phone_rounded,
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _rentController,
                          label: 'Rent Amount',
                          hint: 'Enter monthly rent',
                          icon: Icons.currency_rupee_rounded,
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _notesController,
                          label: 'Notes',
                          hint: 'Additional information',
                          icon: Icons.notes_rounded,
                          maxLines: 3,
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () => _saveProperty(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: DesignSystem.primary.shade500,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.check_circle_rounded,
                                  size: 22,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'Add to Board',
                                  style: TextStyle(
                                    fontFamily: 'gilroy',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: TextStyle(
        fontFamily: 'gilroy',
        color: context.tokens.text.primary,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: context.tokens.text.secondary),
        labelStyle: TextStyle(
          fontFamily: 'gilroy',
          color: context.tokens.text.secondary,
        ),
        hintStyle: TextStyle(
          fontFamily: 'gilroy',
          color: context.tokens.text.tertiary,
        ),
        filled: true,
        fillColor: context.tokens.surface.base,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.tokens.border.default_),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.tokens.border.subtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: DesignSystem.primary.shade500,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  // void _populateFromOcr(CaptureOcrCompleted state) {
  //   // Populate title from property type
  //   if (state.ocrResult.propertyType != null && _titleController.text.isEmpty) {
  //     _titleController.text = state.ocrResult.propertyType!;
  //   }

  //   // Populate address from captured image location
  //   if (state.capturedImage.address != null &&
  //       _addressController.text.isEmpty) {
  //     _addressController.text = state.capturedImage.address!;
  //   }

  //   // Populate owner phone from OCR
  //   if (state.ocrResult.contactNumber != null &&
  //       _ownerPhoneController.text.isEmpty) {
  //     _ownerPhoneController.text = state.ocrResult.contactNumber!;
  //   }
  // }

  Future<void> _saveProperty(BuildContext context) async {
    final state = context.read<CaptureBloc>().state;
    String? imagePath;

    if (state is CaptureImageCaptured) {
      imagePath = state.capturedImage.imagePath;
    } else if (state is CaptureOcrProcessing) {
      imagePath = state.capturedImage.imagePath;
    } else if (state is CaptureOcrCompleted) {
      imagePath = state.capturedImage.imagePath;
    }

    if (imagePath == null) {
      AppToast.error(context, message: 'No image available');
      return;
    }

    try {
      // Create financial details object and convert to JSON string
      final financialDetails = FinancialDetails(
        rent: double.tryParse(_rentController.text) ?? 0,
        deposit: 0,
        maintenance: 0,
        miscellaneous: 0,
      );

      // Create property entity with additional photos
      final property = Property(
        id: const Uuid().v4(),
        createdAt: DateTime.now(),
        status: PropertyStatus.lead,
        primaryImagePath: imagePath,
        additionalPhotos: _additionalPhotoPaths.isNotEmpty
            ? _additionalPhotoPaths
            : null,
        title: _titleController.text.isEmpty ? null : _titleController.text,
        address: _addressController.text.isEmpty
            ? null
            : _addressController.text,
        ownerName: _ownerNameController.text.isEmpty
            ? null
            : _ownerNameController.text,
        ownerPhone: _ownerPhoneController.text.isEmpty
            ? null
            : _ownerPhoneController.text,
        rent: _rentController.text.isEmpty
            ? null
            : double.tryParse(_rentController.text),
        financialDetails: financialDetails.toJsonString(),
        notes: _notesController.text.isEmpty ? null : _notesController.text,
      );

      // Save to repository
      final repository = GetIt.instance<PropertyRepository>();
      final result = await repository.create(property);

      if (result.isFailure) {
        throw Exception(
          result.failureOrNull?.message ?? 'Failed to save property',
        );
      }

      // Reset capture state
      context.read<CaptureBloc>().add(CaptureReset());

      // Show success message
      if (context.mounted) {
        AppToast.success(context, message: 'Property added successfully!');

        // Navigate back to board
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (e) {
      if (context.mounted) {
        AppToast.error(
          context,
          message: 'Failed to save property: $e',
          duration: const Duration(seconds: 4),
        );
      }
    }
  }
}
