import '../../domain/repositories/capture_repository.dart';
import '../datasources/capture_datasource.dart';
import '../datasources/ocr_datasource.dart';
import '../models/captured_image_model.dart';
import '../models/ocr_result_model.dart';

class CaptureRepositoryImpl implements CaptureRepository {
  final CaptureDataSource _captureDataSource;
  final OcrDataSource _ocrDataSource;

  CaptureRepositoryImpl({
    required CaptureDataSource captureDataSource,
    required OcrDataSource ocrDataSource,
  }) : _captureDataSource = captureDataSource,
       _ocrDataSource = ocrDataSource;

  @override
  Future<CapturedImageModel> captureFromCamera() async {
    return await _captureDataSource.captureFromCamera();
  }

  @override
  Future<CapturedImageModel> pickFromGallery() async {
    return await _captureDataSource.pickFromGallery();
  }

  @override
  Future<OcrResultModel> processImageWithOcr(String imagePath) async {
    return await _ocrDataSource.processImage(imagePath);
  }

  @override
  Future<bool> requestPermissions() async {
    return await _captureDataSource.requestPermissions();
  }
}
