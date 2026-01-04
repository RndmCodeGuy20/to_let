import 'package:equatable/equatable.dart';

class OcrResultModel extends Equatable {
  final String? propertyType;
  final String? contactNumber;
  final String? extractedText;
  final bool isProcessing;
  final String? error;

  const OcrResultModel({
    this.propertyType,
    this.contactNumber,
    this.extractedText,
    this.isProcessing = false,
    this.error,
  });

  OcrResultModel copyWith({
    String? propertyType,
    String? contactNumber,
    String? extractedText,
    bool? isProcessing,
    String? error,
  }) {
    return OcrResultModel(
      propertyType: propertyType ?? this.propertyType,
      contactNumber: contactNumber ?? this.contactNumber,
      extractedText: extractedText ?? this.extractedText,
      isProcessing: isProcessing ?? this.isProcessing,
      error: error ?? this.error,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'propertyType': propertyType,
      'contactNumber': contactNumber,
      'extractedText': extractedText,
      'isProcessing': isProcessing,
      'error': error,
    };
  }

  factory OcrResultModel.fromJson(Map<String, dynamic> json) {
    return OcrResultModel(
      propertyType: json['propertyType'] as String?,
      contactNumber: json['contactNumber'] as String?,
      extractedText: json['extractedText'] as String?,
      isProcessing: json['isProcessing'] as bool? ?? false,
      error: json['error'] as String?,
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
