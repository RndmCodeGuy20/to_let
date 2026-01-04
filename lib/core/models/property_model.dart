import 'dart:convert';
import 'package:equatable/equatable.dart';
import '../enums/property_status.dart';

/// Data model for property - used in the data layer
class PropertyModel extends Equatable {
  final String id;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final PropertyStatus status;
  final String? primaryImagePath;
  final List<String>? additionalPhotos;
  final String? title;
  final String? address;
  final String? ownerName;
  final String? ownerPhone;
  final double? rent;
  final String? financialDetails;
  final String? notes;

  const PropertyModel({
    required this.id,
    required this.createdAt,
    this.updatedAt,
    required this.status,
    this.primaryImagePath,
    this.additionalPhotos,
    this.title,
    this.address,
    this.ownerName,
    this.ownerPhone,
    this.rent,
    this.financialDetails,
    this.notes,
  });

  PropertyModel copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    PropertyStatus? status,
    String? primaryImagePath,
    List<String>? additionalPhotos,
    String? title,
    String? address,
    String? ownerName,
    String? ownerPhone,
    double? rent,
    String? financialDetails,
    String? notes,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      status: status ?? this.status,
      primaryImagePath: primaryImagePath ?? this.primaryImagePath,
      additionalPhotos: additionalPhotos ?? this.additionalPhotos,
      title: title ?? this.title,
      address: address ?? this.address,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      rent: rent ?? this.rent,
      financialDetails: financialDetails ?? this.financialDetails,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'status': status.name,
      'primaryImagePath': primaryImagePath,
      'additionalPhotos': additionalPhotos != null
          ? jsonEncode(additionalPhotos)
          : null,
      'title': title,
      'address': address,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
      'rent': rent,
      'financialDetails': financialDetails,
      'notes': notes,
    };
  }

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      status: PropertyStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => PropertyStatus.lead,
      ),
      primaryImagePath: json['primaryImagePath'] as String?,
      additionalPhotos: json['additionalPhotos'] != null
          ? List<String>.from(jsonDecode(json['additionalPhotos'] as String))
          : null,
      title: json['title'] as String?,
      address: json['address'] as String?,
      ownerName: json['ownerName'] as String?,
      ownerPhone: json['ownerPhone'] as String?,
      rent: json['rent'] as double?,
      financialDetails: json['financialDetails'] as String?,
      notes: json['notes'] as String?,
    );
  }

  @override
  List<Object?> get props => [
    id,
    createdAt,
    updatedAt,
    status,
    primaryImagePath,
    additionalPhotos,
    title,
    address,
    ownerName,
    ownerPhone,
    rent,
    financialDetails,
    notes,
  ];
}
