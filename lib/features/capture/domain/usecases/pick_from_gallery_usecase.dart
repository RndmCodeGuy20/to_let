import '../entities/captured_image.dart';
import '../repositories/capture_repository.dart';

class PickFromGalleryUseCase {
  final CaptureRepository _repository;

  PickFromGalleryUseCase(this._repository);

  Future<CapturedImage> call() async {
    final model = await _repository.pickFromGallery();
    return CapturedImage.fromModel(model);
  }
}
