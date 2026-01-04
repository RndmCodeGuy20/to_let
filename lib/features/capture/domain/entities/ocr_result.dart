import 'package:equatable/equatable.dart';
import '../../data/models/ocr_result_model.dart';

class OcrResult extends Equatable {
  final String? propertyType;
  final String? contactNumber;
  final String? extractedText;
  final bool isProcessing;
  final String? error;

  const OcrResult({
    this.propertyType,
    this.contactNumber,
    this.extractedText,
    this.isProcessing = false,
    this.error,
  });

  factory OcrResult.fromModel(OcrResultModel model) {
    return OcrResult(
      propertyType: model.propertyType,
      contactNumber: model.contactNumber,
      extractedText: model.extractedText,
      isProcessing: model.isProcessing,
      error: model.error,
    );
  }

  OcrResultModel toModel() {
    return OcrResultModel(
      propertyType: propertyType,
      contactNumber: contactNumber,
      extractedText: extractedText,
      isProcessing: isProcessing,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    propertyType,
    contactNumber,
    extractedText,
    isProcessing,
    error,
  ];
}
