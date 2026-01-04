import 'package:equatable/equatable.dart';
import '../enums/property_status.dart';
import '../models/property_model.dart';

/// Domain entity for property - used in business logic layer
class Property extends Equatable {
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
  final String?
  financialDetails; // JSON string: {"rent": 0, "deposit": 0, "maintenance": 0, "miscellaneous": 0}
  final String? notes;

  const Property({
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

  Property copyWith({
    PropertyStatus? status,
    String? title,
    String? address,
    String? ownerName,
    String? ownerPhone,
    double? rent,
    String? financialDetails,
    String? notes,
    String? primaryImagePath,
    List<String>? additionalPhotos,
  }) {
    return Property(
      id: id,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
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

  /// Convert from data model to domain entity
  factory Property.fromModel(PropertyModel model) {
    return Property(
      id: model.id,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      status: model.status,
      primaryImagePath: model.primaryImagePath,
      additionalPhotos: model.additionalPhotos,
      title: model.title,
      address: model.address,
      ownerName: model.ownerName,
      ownerPhone: model.ownerPhone,
      rent: model.rent,
      financialDetails: model.financialDetails,
      notes: model.notes,
    );
  }

  /// Convert from domain entity to data model
  PropertyModel toModel() {
    return PropertyModel(
      id: id,
      createdAt: createdAt,
      updatedAt: updatedAt,
      status: status,
      primaryImagePath: primaryImagePath,
      additionalPhotos: additionalPhotos,
      title: title,
      address: address,
      ownerName: ownerName,
      ownerPhone: ownerPhone,
      rent: rent,
      financialDetails: financialDetails,
      notes: notes,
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
