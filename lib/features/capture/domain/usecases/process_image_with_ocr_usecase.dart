import '../entities/ocr_result.dart';
import '../repositories/capture_repository.dart';

class ProcessImageWithOcrUseCase {
  final CaptureRepository _repository;

  ProcessImageWithOcrUseCase(this._repository);

  Future<OcrResult> call(String imagePath) async {
    final model = await _repository.processImageWithOcr(imagePath);
    return OcrResult.fromModel(model);
  }
}
