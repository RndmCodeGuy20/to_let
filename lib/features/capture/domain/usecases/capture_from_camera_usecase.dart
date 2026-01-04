import '../entities/captured_image.dart';
import '../repositories/capture_repository.dart';

class CaptureFromCameraUseCase {
  final CaptureRepository _repository;

  CaptureFromCameraUseCase(this._repository);

  Future<CapturedImage> call() async {
    final model = await _repository.captureFromCamera();
    return CapturedImage.fromModel(model);
  }
}
