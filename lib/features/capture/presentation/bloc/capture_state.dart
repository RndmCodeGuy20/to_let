import 'package:equatable/equatable.dart';
import '../../domain/entities/captured_image.dart';
import '../../domain/entities/ocr_result.dart';

abstract class CaptureState extends Equatable {
  const CaptureState();

  @override
  List<Object?> get props => [];
}

class CaptureInitial extends CaptureState {}

class CaptureRequestingPermissions extends CaptureState {}

class CapturePermissionsGranted extends CaptureState {}

class CapturePermissionsDenied extends CaptureState {}

class CaptureCapturing extends CaptureState {}

class CaptureImageCaptured extends CaptureState {
  final CapturedImage capturedImage;

  const CaptureImageCaptured(this.capturedImage);

  @override
  List<Object?> get props => [capturedImage];
}

class CaptureOcrProcessing extends CaptureState {
  final CapturedImage capturedImage;

  const CaptureOcrProcessing(this.capturedImage);

  @override
  List<Object?> get props => [capturedImage];
}

class CaptureOcrCompleted extends CaptureState {
  final CapturedImage capturedImage;
  final OcrResult ocrResult;

  const CaptureOcrCompleted({
    required this.capturedImage,
    required this.ocrResult,
  });

  @override
  List<Object?> get props => [capturedImage, ocrResult];
}

class CaptureError extends CaptureState {
  final String message;

  const CaptureError(this.message);

  @override
  List<Object?> get props => [message];
}
