import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import '../../domain/usecases/capture_from_camera_usecase.dart';
import '../../domain/usecases/pick_from_gallery_usecase.dart';
import '../../domain/usecases/process_image_with_ocr_usecase.dart';
import '../../domain/usecases/request_permissions_usecase.dart';
import 'capture_event.dart';
import 'capture_state.dart';

class CaptureBloc extends Bloc<CaptureEvent, CaptureState> {
  final CaptureFromCameraUseCase _captureFromCameraUseCase;
  final PickFromGalleryUseCase _pickFromGalleryUseCase;
  final ProcessImageWithOcrUseCase _processImageWithOcrUseCase;
  final RequestPermissionsUseCase _requestPermissionsUseCase;
  final Logger _logger;

  CaptureBloc({
    required CaptureFromCameraUseCase captureFromCameraUseCase,
    required PickFromGalleryUseCase pickFromGalleryUseCase,
    required ProcessImageWithOcrUseCase processImageWithOcrUseCase,
    required RequestPermissionsUseCase requestPermissionsUseCase,
    Logger? logger,
  }) : _captureFromCameraUseCase = captureFromCameraUseCase,
       _pickFromGalleryUseCase = pickFromGalleryUseCase,
       _processImageWithOcrUseCase = processImageWithOcrUseCase,
       _requestPermissionsUseCase = requestPermissionsUseCase,
       _logger = logger ?? Logger(),
       super(CaptureInitial()) {
    on<CaptureRequestPermissions>(_onRequestPermissions);
    on<CaptureCameraPressed>(_onCameraPressed);
    on<CaptureGalleryPressed>(_onGalleryPressed);
    on<CaptureProcessWithOcr>(_onProcessWithOcr);
    on<CaptureReset>(_onReset);
  }

  Future<void> _onRequestPermissions(
    CaptureRequestPermissions event,
    Emitter<CaptureState> emit,
  ) async {
    try {
      emit(CaptureRequestingPermissions());
      final granted = await _requestPermissionsUseCase();

      if (granted) {
        emit(CapturePermissionsGranted());
      } else {
        emit(CapturePermissionsDenied());
      }
    } catch (e) {
      _logger.e('Error requesting permissions: $e');
      emit(CaptureError('Failed to request permissions: $e'));
    }
  }

  Future<void> _onCameraPressed(
    CaptureCameraPressed event,
    Emitter<CaptureState> emit,
  ) async {
    try {
      emit(CaptureCapturing());
      final capturedImage = await _captureFromCameraUseCase();

      emit(CaptureImageCaptured(capturedImage));

      // Automatically start OCR processing
      add(CaptureProcessWithOcr(capturedImage.imagePath));
    } catch (e) {
      _logger.e('Error capturing from camera: $e');
      emit(CaptureError('Failed to capture image: $e'));
    }
  }

  Future<void> _onGalleryPressed(
    CaptureGalleryPressed event,
    Emitter<CaptureState> emit,
  ) async {
    try {
      emit(CaptureCapturing());
      final capturedImage = await _pickFromGalleryUseCase();

      emit(CaptureImageCaptured(capturedImage));

      // Automatically start OCR processing
      add(CaptureProcessWithOcr(capturedImage.imagePath));
    } catch (e) {
      _logger.e('Error picking from gallery: $e');
      emit(CaptureError('Failed to pick image: $e'));
    }
  }

  Future<void> _onProcessWithOcr(
    CaptureProcessWithOcr event,
    Emitter<CaptureState> emit,
  ) async {
    // Get the captured image from current state
    if (state is! CaptureImageCaptured) {
      return;
    }

    final capturedImage = (state as CaptureImageCaptured).capturedImage;

    try {
      emit(CaptureOcrProcessing(capturedImage));
      final ocrResult = await _processImageWithOcrUseCase(event.imagePath);

      emit(
        CaptureOcrCompleted(capturedImage: capturedImage, ocrResult: ocrResult),
      );
    } catch (e) {
      _logger.e('Error processing OCR: $e');
      emit(CaptureError('Failed to process image: $e'));
    }
  }

  Future<void> _onReset(CaptureReset event, Emitter<CaptureState> emit) async {
    emit(CaptureInitial());
  }
}
