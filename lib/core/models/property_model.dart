import 'dart:convert';
import 'package:to_let/core/entities/property.dart';
import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/enums/property_type.dart';
import 'package:to_let/core/enums/property_source.dart';

/// Data-layer model mirroring the Drift Properties table.
/// Bridges PropertyRow (generated) ↔ Property entity.
class PropertyModel {
  final String id;
  final String? brokerId;
  final double latitude;
  final double longitude;
  final String? resolvedAddress;
  final String? neighborhood;
  final PropertyType type;
  final PropertySource source;
  final List<String> photoUris;
  final String? ownerName;
  final String? ownerPhone;
  final int? rentMonthly;
  final int? deposit;
  final int? maintenance;
  final int? miscellaneous;
  final bool? hasParking;
  final bool? hasPowerBackup;
  final bool? hasCctv;
  final bool? isPetFriendly;
  final String? facing;
  final String? furnishing;
  final int? balconies;
  final KanbanStatus status;
  final int? floorNumber;
  final bool addressResolved;
  final bool phoneExtracted;
  final bool rentExtracted;
  final DateTime capturedAt;
  final DateTime? lastContactedAt;
  final String? notes;
  final double? distanceKm;

  const PropertyModel({
    required this.id,
    this.brokerId,
    required this.latitude,
    required this.longitude,
    this.resolvedAddress,
    this.neighborhood,
    required this.type,
    required this.source,
    this.photoUris = const [],
    this.ownerName,
    this.ownerPhone,
    this.rentMonthly,
    this.deposit,
    this.maintenance,
    this.miscellaneous,
    this.hasParking,
    this.hasPowerBackup,
    this.hasCctv,
    this.isPetFriendly,
    this.facing,
    this.furnishing,
    this.balconies,
    required this.status,
    this.floorNumber,
    this.addressResolved = false,
    this.phoneExtracted = false,
    this.rentExtracted = false,
    required this.capturedAt,
    this.lastContactedAt,
    this.notes,
    this.distanceKm,
  });

  // ── Entity conversion ─────────────────────────────────────────────────────

  Property toEntity() => Property(
        id: id,
        brokerId: brokerId,
        latitude: latitude,
        longitude: longitude,
        resolvedAddress: resolvedAddress,
        neighborhood: neighborhood,
        type: type,
        source: source,
        photoUris: photoUris,
        owner: ownerPhone != null
            ? OwnerContact(name: ownerName, phone: ownerPhone!)
            : null,
        financials: FinancialDetails(
          rentMonthly: rentMonthly,
          deposit: deposit,
          maintenance: maintenance,
          miscellaneous: miscellaneous,
        ),
        amenities: PropertyAmenities(
          hasParking: hasParking,
          hasPowerBackup: hasPowerBackup,
          hasCctv: hasCctv,
          isPetFriendly: isPetFriendly,
          facing: facing,
          furnishing: furnishing,
          balconies: balconies,
        ),
        status: status,
        floorNumber: floorNumber,
        isPetFriendly: isPetFriendly ?? false,
        confidence: ExtractionConfidence(
          addressResolved: addressResolved,
          phoneExtracted: phoneExtracted,
          rentExtracted: rentExtracted,
        ),
        capturedAt: capturedAt,
        lastContactedAt: lastContactedAt,
        notes: notes,
        distanceKm: distanceKm,
      );

  factory PropertyModel.fromEntity(Property p) => PropertyModel(
        id: p.id,
        brokerId: p.brokerId,
        latitude: p.latitude,
        longitude: p.longitude,
        resolvedAddress: p.resolvedAddress,
        neighborhood: p.neighborhood,
        type: p.type,
        source: p.source,
        photoUris: p.photoUris,
        ownerName: p.owner?.name,
        ownerPhone: p.owner?.phone,
        rentMonthly: p.financials.rentMonthly,
        deposit: p.financials.deposit,
        maintenance: p.financials.maintenance,
        miscellaneous: p.financials.miscellaneous,
        hasParking: p.amenities.hasParking,
        hasPowerBackup: p.amenities.hasPowerBackup,
        hasCctv: p.amenities.hasCctv,
        isPetFriendly: p.amenities.isPetFriendly,
        facing: p.amenities.facing,
        furnishing: p.amenities.furnishing,
        balconies: p.amenities.balconies,
        status: p.status,
        floorNumber: p.floorNumber,
        addressResolved: p.confidence.addressResolved,
        phoneExtracted: p.confidence.phoneExtracted,
        rentExtracted: p.confidence.rentExtracted,
        capturedAt: p.capturedAt,
        lastContactedAt: p.lastContactedAt,
        notes: p.notes,
        distanceKm: p.distanceKm,
      );

  // ── JSON (for in-memory datasource + tests) ───────────────────────────────

  Map<String, dynamic> toJson() => {
        'id': id,
        'brokerId': brokerId,
        'latitude': latitude,
        'longitude': longitude,
        'resolvedAddress': resolvedAddress,
        'neighborhood': neighborhood,
        'type': type.index,
        'source': source.index,
        'photoUris': jsonEncode(photoUris),
        'ownerName': ownerName,
        'ownerPhone': ownerPhone,
        'rentMonthly': rentMonthly,
        'deposit': deposit,
        'maintenance': maintenance,
        'miscellaneous': miscellaneous,
        'hasParking': hasParking,
        'hasPowerBackup': hasPowerBackup,
        'hasCctv': hasCctv,
        'isPetFriendly': isPetFriendly,
        'facing': facing,
        'furnishing': furnishing,
        'balconies': balconies,
        'status': status.index,
        'floorNumber': floorNumber,
        'addressResolved': addressResolved,
        'phoneExtracted': phoneExtracted,
        'rentExtracted': rentExtracted,
        'capturedAt': capturedAt.toIso8601String(),
        'lastContactedAt': lastContactedAt?.toIso8601String(),
        'notes': notes,
        'distanceKm': distanceKm,
      };

  factory PropertyModel.fromJson(Map<String, dynamic> json) => PropertyModel(
        id: json['id'] as String,
        brokerId: json['brokerId'] as String?,
        latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
        longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
        resolvedAddress: json['resolvedAddress'] as String?,
        neighborhood: json['neighborhood'] as String?,
        type: PropertyType.values[(json['type'] as int? ?? 5)
            .clamp(0, PropertyType.values.length - 1)],
        source: PropertySource.values[(json['source'] as int? ?? 2)
            .clamp(0, PropertySource.values.length - 1)],
        photoUris: json['photoUris'] != null
            ? List<String>.from(jsonDecode(json['photoUris'] as String))
            : const [],
        ownerName: json['ownerName'] as String?,
        ownerPhone: json['ownerPhone'] as String?,
        rentMonthly: json['rentMonthly'] as int?,
        deposit: json['deposit'] as int?,
        maintenance: json['maintenance'] as int?,
        miscellaneous: json['miscellaneous'] as int?,
        hasParking: json['hasParking'] as bool?,
        hasPowerBackup: json['hasPowerBackup'] as bool?,
        hasCctv: json['hasCctv'] as bool?,
        isPetFriendly: json['isPetFriendly'] as bool?,
        facing: json['facing'] as String?,
        furnishing: json['furnishing'] as String?,
        balconies: json['balconies'] as int?,
        status: KanbanStatus.values[(json['status'] as int? ?? 0)
            .clamp(0, KanbanStatus.values.length - 1)],
        floorNumber: json['floorNumber'] as int?,
        addressResolved: json['addressResolved'] as bool? ?? false,
        phoneExtracted: json['phoneExtracted'] as bool? ?? false,
        rentExtracted: json['rentExtracted'] as bool? ?? false,
        capturedAt: DateTime.parse(json['capturedAt'] as String),
        lastContactedAt: json['lastContactedAt'] != null
            ? DateTime.parse(json['lastContactedAt'] as String)
            : null,
        notes: json['notes'] as String?,
        distanceKm: (json['distanceKm'] as num?)?.toDouble(),
      );
}
