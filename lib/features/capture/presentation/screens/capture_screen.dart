import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_let/design_system/app_theme.dart';
import '../../../../design_system/components/app_toast.dart';
import '../../../../design_system/material/theme_context.dart';
import '../bloc/capture_bloc.dart';
import '../bloc/capture_event.dart';
import '../bloc/capture_state.dart';
import 'capture_preview_screen.dart';

/// Main capture screen with camera and gallery options
class CaptureScreen extends StatefulWidget {
  const CaptureScreen({super.key});

  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  @override
  void initState() {
    super.initState();
    // Request permissions after first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<CaptureBloc>().add(CaptureRequestPermissions());
      }
    });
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
          'Capture Property',
          style: TextStyle(
            fontFamily: 'gilroy',
            color: context.tokens.text.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<CaptureBloc, CaptureState>(
        listener: (context, state) {
          if (state is CaptureImageCaptured) {
            // Navigate to preview screen only once when image is captured
            final captureBloc = context.read<CaptureBloc>();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: captureBloc,
                  child: const CapturePreviewScreen(),
                ),
              ),
            );
          } else if (state is CaptureError) {
            AppToast.error(context, message: state.message);
          } else if (state is CapturePermissionsDenied) {
            _showPermissionsDeniedDialog(context);
          }
        },
        builder: (context, state) {
          if (state is CaptureRequestingPermissions) {
            return Center(
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: context.tokens.surface.base,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      color: DesignSystem.primary.shade500,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Requesting permissions...',
                      style: TextStyle(
                        color: context.tokens.text.primary,
                        fontFamily: 'gilroy',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is CaptureCapturing) {
            return Center(
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: context.tokens.surface.base,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      color: DesignSystem.primary.shade500,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Processing...',
                      style: TextStyle(
                        color: context.tokens.text.primary,
                        fontFamily: 'gilroy',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  // Icon illustration
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: DesignSystem.primary.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.camera_alt_rounded,
                      size: 80,
                      color: DesignSystem.primary.shade500,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Title
                  Text(
                    'Capture Property',
                    style: TextStyle(
                      fontFamily: 'gilroy',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: context.tokens.text.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Description
                  Text(
                    'Take a photo or choose from gallery to automatically extract property details',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'gilroy',
                      fontSize: 15,
                      color: context.tokens.text.secondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 48),
                  // Camera button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed:
                          state is CapturePermissionsGranted ||
                              state is CaptureInitial
                          ? () {
                              context.read<CaptureBloc>().add(
                                CaptureCameraPressed(),
                              );
                            }
                          : null,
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
                          const Icon(Icons.camera_alt_rounded, size: 22),
                          const SizedBox(width: 12),
                          Text(
                            'Take Photo',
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
                  // Gallery button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton(
                      onPressed:
                          state is CapturePermissionsGranted ||
                              state is CaptureInitial
                          ? () {
                              context.read<CaptureBloc>().add(
                                CaptureGalleryPressed(),
                              );
                            }
                          : null,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.tokens.text.primary,
                        side: BorderSide(
                          color: context.tokens.border.default_,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.photo_library_rounded, size: 22),
                          const SizedBox(width: 12),
                          Text(
                            'Choose from Gallery',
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
                  const SizedBox(height: 32),
                  // Info card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.tokens.surface.base,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: context.tokens.border.subtle),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: DesignSystem.info.shade500,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'We\'ll extract details like address, contact info, and rent from the image',
                            style: TextStyle(
                              fontFamily: 'gilroy',
                              fontSize: 13,
                              color: context.tokens.text.secondary,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showPermissionsDeniedDialog(BuildContext context) {
    final captureBloc = context.read<CaptureBloc>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permissions Required'),
        content: const Text(
          'Camera and location permissions are required to capture property details. '
          'Please grant the permissions in your device settings.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop(); // Go back to previous screen
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              captureBloc.add(CaptureRequestPermissions());
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
