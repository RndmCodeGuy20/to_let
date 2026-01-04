import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../models/ocr_result_model.dart';
import 'package:to_let/core/utils/app_logger.dart';

/// Data source for OCR text recognition
abstract class OcrDataSource {
  /// Process image and extract text
  Future<OcrResultModel> processImage(String imagePath);

  /// Extract property type from text
  String? extractPropertyType(String text);

  /// Extract contact number from text
  String? extractContactNumber(String text);
}

class OcrDataSourceImpl implements OcrDataSource {
  final TextRecognizer _textRecognizer;

  OcrDataSourceImpl({TextRecognizer? textRecognizer})
    : _textRecognizer =
          textRecognizer ?? TextRecognizer(script: TextRecognitionScript.latin);

  @override
  Future<OcrResultModel> processImage(String imagePath) async {
    try {
      AppLogger.info('OCR: Starting OCR processing for image: $imagePath');
      final inputImage = InputImage.fromFile(File(imagePath));
      final RecognizedText recognizedText = await _textRecognizer.processImage(
        inputImage,
      );

      final extractedText = recognizedText.text;
      AppLogger.debug('OCR: Extracted text: $extractedText');
      final propertyType = extractPropertyType(extractedText);
      AppLogger.debug('OCR: Extracted property type: $propertyType');
      final contactNumber = extractContactNumber(extractedText);
      AppLogger.debug('OCR: Extracted contact number: $contactNumber');

      return OcrResultModel(
        extractedText: extractedText,
        propertyType: propertyType,
        contactNumber: contactNumber,
        isProcessing: false,
      );
    } catch (e) {
      AppLogger.error('OCR: Failed to process image', e);
      return OcrResultModel(
        isProcessing: false,
        error: 'Failed to process image: $e',
      );
    }
  }

  @override
  String? extractPropertyType(String text) {
    final upperText = text.toUpperCase();

    AppLogger.info('OCR: Extracting property type from text: $upperText');

    // Common property type patterns
    final patterns = [
      RegExp(r'(\d+)\s*BHK'),
      RegExp(r'(\d+)\s*BEDROOM'),
      RegExp(r'(\d+)\s*BED'),
      RegExp(r'STUDIO'),
      RegExp(r'(\d+)\s*RK'),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(upperText);
      if (match != null) {
        AppLogger.debug(
          'OCR: Property type pattern matched: ${pattern.pattern}',
        );
        if (match.group(0)!.contains('STUDIO')) {
          AppLogger.info('OCR: Property type identified as Studio');
          return 'Studio';
        }
        final number = match.group(1);
        if (number != null) {
          if (upperText.contains('RK')) {
            AppLogger.info('OCR: Property type identified as ${number}RK');
            return '${number}RK';
          }
          AppLogger.info('OCR: Property type identified as ${number}BHK');
          return '${number}BHK';
        }
      }
    }

    return null;
  }

  @override
  String? extractContactNumber(String text) {
    AppLogger.info('OCR: Extracting contact number from text: $text');
    // Indian phone number patterns
    final patterns = [
      RegExp(r'\+91[\s-]?[6-9]\d{9}'),
      RegExp(r'91[\s-]?[6-9]\d{9}'),
      RegExp(r'[6-9]\d{9}'),
      RegExp(r'\d{5}[\s-]\d{5}'),
      RegExp(r'\d{3}[\s-]\d{3}[\s-]\d{4}'),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(text);
      if (match != null) {
        AppLogger.debug(
          'OCR: Contact number pattern matched: ${pattern.pattern}',
        );
        // Clean up the number
        String number = match.group(0)!;
        number = number.replaceAll(RegExp(r'[\s-]'), '');

        // Ensure it's a valid length
        if (number.length == 10 || number.length == 12 || number.length == 13) {
          AppLogger.info('OCR: Contact number identified: $number');
          return number;
        }
      }
    }

    return null;
  }

  /// Dispose the text recognizer
  void dispose() {
    AppLogger.info('OCR: Disposing TextRecognizer');
    _textRecognizer.close();
  }
}
