import 'package:equatable/equatable.dart';

class CapturedImageModel extends Equatable {
  final String imagePath;
  final DateTime capturedAt;
  final double? latitude;
  final double? longitude;
  final String? address;

  const CapturedImageModel({
    required this.imagePath,
    required this.capturedAt,
    this.latitude,
    this.longitude,
    this.address,
  });

  CapturedImageModel copyWith({
    String? imagePath,
    DateTime? capturedAt,
    double? latitude,
    double? longitude,
    String? address,
  }) {
    return CapturedImageModel(
      imagePath: imagePath ?? this.imagePath,
      capturedAt: capturedAt ?? this.capturedAt,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imagePath': imagePath,
      'capturedAt': capturedAt.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
    };
  }

  factory CapturedImageModel.fromJson(Map<String, dynamic> json) {
    return CapturedImageModel(
      imagePath: json['imagePath'] as String,
      capturedAt: DateTime.parse(json['capturedAt'] as String),
      latitude: json['latitude'] as double?,
      longitude: json['longitude'] as double?,
      address: json['address'] as String?,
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
