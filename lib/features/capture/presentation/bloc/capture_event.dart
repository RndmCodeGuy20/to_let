import 'package:equatable/equatable.dart';

/// Base event for capture feature
abstract class CaptureEvent extends Equatable {
  const CaptureEvent();

  @override
  List<Object?> get props => [];
}

/// Request permissions event
class CaptureRequestPermissions extends CaptureEvent {}

/// Capture from camera event
class CaptureCameraPressed extends CaptureEvent {}

/// Pick from gallery event
class CaptureGalleryPressed extends CaptureEvent {}

/// Process image with OCR event
class CaptureProcessWithOcr extends CaptureEvent {
  final String imagePath;

  const CaptureProcessWithOcr(this.imagePath);

  @override
  List<Object?> get props => [imagePath];
}

/// Reset capture state
class CaptureReset extends CaptureEvent {}
