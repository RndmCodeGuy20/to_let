import 'package:equatable/equatable.dart';
import '../../data/models/captured_image_model.dart';

class CapturedImage extends Equatable {
  final String imagePath;
  final DateTime capturedAt;
  final double? latitude;
  final double? longitude;
  final String? address;

  const CapturedImage({
    required this.imagePath,
    required this.capturedAt,
    this.latitude,
    this.longitude,
    this.address,
  });

  factory CapturedImage.fromModel(CapturedImageModel model) {
    return CapturedImage(
      imagePath: model.imagePath,
      capturedAt: model.capturedAt,
      latitude: model.latitude,
      longitude: model.longitude,
      address: model.address,
    );
  }

  CapturedImageModel toModel() {
    return CapturedImageModel(
      imagePath: imagePath,
      capturedAt: capturedAt,
      latitude: latitude,
      longitude: longitude,
      address: address,
    );
  }

  @override
  List<Object?> get props => [
    imagePath,
    capturedAt,
    latitude,
    longitude,
    address,
  ];
}
