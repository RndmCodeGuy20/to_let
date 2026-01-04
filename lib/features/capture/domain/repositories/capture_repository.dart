import '../../data/models/captured_image_model.dart';
import '../../data/models/ocr_result_model.dart';

abstract class CaptureRepository {
  Future<CapturedImageModel> captureFromCamera();
  Future<CapturedImageModel> pickFromGallery();
  Future<OcrResultModel> processImageWithOcr(String imagePath);
  Future<bool> requestPermissions();
}
