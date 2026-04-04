import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/enums/property_source.dart';
import 'package:to_let/core/enums/property_type.dart';
import 'package:to_let/core/entities/call_log_entry.dart';

class Property {
  final String id;
  final String? brokerId; // null = direct owner listing
  final double latitude;
  final double longitude;
  final String? resolvedAddress; // from reverse geocode
  final String? neighborhood; // locality fallback for card title
  final PropertyType type;
  final PropertySource source;
  final List<String> photoUris;
  final OwnerContact? owner;
  final FinancialDetails financials;
  final PropertyAmenities amenities;
  final KanbanStatus status;
  final int? floorNumber;
  final bool isPetFriendly;
  final ExtractionConfidence confidence;
  final DateTime capturedAt;
  final DateTime? lastContactedAt;
  final List<CallLogEntry> callLog;
  final String? notes;
  final double? distanceKm; // computed at runtime, stored for sorting

  const Property({
    required this.id,
    this.brokerId,
    required this.latitude,
    required this.longitude,
    this.resolvedAddress,
    this.neighborhood,
    required this.type,
    required this.source,
    this.photoUris = const [],
    this.owner,
    required this.financials,
    required this.amenities,
    required this.status,
    this.floorNumber,
    this.isPetFriendly = false,
    required this.confidence,
    required this.capturedAt,
    this.lastContactedAt,
    this.callLog = const [],
    this.notes,
    this.distanceKm,
  });

  /// Title fallback chain: neighborhood → resolvedAddress → 'Unknown area'
  /// Never exposes a raw UUID as title.
  String get displayTitle =>
      neighborhood?.isNotEmpty == true
          ? neighborhood!
          : resolvedAddress?.isNotEmpty == true
              ? resolvedAddress!
              : 'Unknown area';

  Property copyWith({
    String? id,
    String? brokerId,
    bool clearBrokerId = false,
    double? latitude,
    double? longitude,
    String? resolvedAddress,
    bool clearResolvedAddress = false,
    String? neighborhood,
    bool clearNeighborhood = false,
    PropertyType? type,
    PropertySource? source,
    List<String>? photoUris,
    OwnerContact? owner,
    bool clearOwner = false,
    FinancialDetails? financials,
    PropertyAmenities? amenities,
    KanbanStatus? status,
    int? floorNumber,
    bool clearFloorNumber = false,
    bool? isPetFriendly,
    ExtractionConfidence? confidence,
    DateTime? capturedAt,
    DateTime? lastContactedAt,
    bool clearLastContactedAt = false,
    List<CallLogEntry>? callLog,
    String? notes,
    bool clearNotes = false,
    double? distanceKm,
    bool clearDistanceKm = false,
  }) {
    return Property(
      id: id ?? this.id,
      brokerId: clearBrokerId ? null : (brokerId ?? this.brokerId),
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      resolvedAddress: clearResolvedAddress
          ? null
          : (resolvedAddress ?? this.resolvedAddress),
      neighborhood:
          clearNeighborhood ? null : (neighborhood ?? this.neighborhood),
      type: type ?? this.type,
      source: source ?? this.source,
      photoUris: photoUris ?? this.photoUris,
      owner: clearOwner ? null : (owner ?? this.owner),
      financials: financials ?? this.financials,
      amenities: amenities ?? this.amenities,
      status: status ?? this.status,
      floorNumber:
          clearFloorNumber ? null : (floorNumber ?? this.floorNumber),
      isPetFriendly: isPetFriendly ?? this.isPetFriendly,
      confidence: confidence ?? this.confidence,
      capturedAt: capturedAt ?? this.capturedAt,
      lastContactedAt: clearLastContactedAt
          ? null
          : (lastContactedAt ?? this.lastContactedAt),
      callLog: callLog ?? this.callLog,
      notes: clearNotes ? null : (notes ?? this.notes),
      distanceKm:
          clearDistanceKm ? null : (distanceKm ?? this.distanceKm),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class OwnerContact {
  final String? name;
  final String phone;

  const OwnerContact({this.name, required this.phone});
}

// ─────────────────────────────────────────────────────────────────────────────

class FinancialDetails {
  final int? rentMonthly;
  final int? deposit;
  final int? maintenance;
  final int? miscellaneous;

  const FinancialDetails({
    this.rentMonthly,
    this.deposit,
    this.maintenance,
    this.miscellaneous,
  });

  /// Total monthly cost excluding deposit. Null if rent is unknown.
  int? get totalMonthly => rentMonthly == null
      ? null
      : rentMonthly! + (maintenance ?? 0) + (miscellaneous ?? 0);

  /// Deposit expressed in months of rent. Null if either value is missing.
  int? get depositMonths =>
      (rentMonthly != null && deposit != null && rentMonthly! > 0)
          ? (deposit! / rentMonthly!).round()
          : null;
}

// ─────────────────────────────────────────────────────────────────────────────

class PropertyAmenities {
  final bool? hasParking;
  final bool? hasPowerBackup;
  final bool? hasCctv;
  final bool? isPetFriendly;
  final String? facing; // 'North', 'East', etc.
  final String? furnishing; // 'Unfurnished', 'Semi-furnished', 'Furnished'
  final int? balconies;

  const PropertyAmenities({
    this.hasParking,
    this.hasPowerBackup,
    this.hasCctv,
    this.isPetFriendly,
    this.facing,
    this.furnishing,
    this.balconies,
  });
}

// ─────────────────────────────────────────────────────────────────────────────

class ExtractionConfidence {
  final bool addressResolved;
  final bool phoneExtracted;
  final bool rentExtracted;

  const ExtractionConfidence({
    this.addressResolved = false,
    this.phoneExtracted = false,
    this.rentExtracted = false,
  });

  bool get isComplete => addressResolved && phoneExtracted;
  bool get hasAnyIssue => !addressResolved || !phoneExtracted;
}
