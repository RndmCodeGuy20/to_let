import 'package:to_let/core/enums/broker_reliability.dart';

class Broker {
  final String id;
  final String? name;
  final String phone;
  final BrokerReliability reliability;
  final String? notes;
  final DateTime addedAt;
  final int propertyCount; // computed, not stored

  const Broker({
    required this.id,
    this.name,
    required this.phone,
    this.reliability = BrokerReliability.unknown,
    this.notes,
    required this.addedAt,
    this.propertyCount = 0,
  });

  String get displayName =>
      name ?? 'Broker ${phone.substring(phone.length - 4)}';

  String get initials {
    if (name == null) return 'B';
    final parts = name!.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name![0].toUpperCase();
  }

  Broker copyWith({
    String? name,
    String? phone,
    BrokerReliability? reliability,
    String? notes,
    DateTime? addedAt,
    int? propertyCount,
  }) {
    return Broker(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      reliability: reliability ?? this.reliability,
      notes: notes ?? this.notes,
      addedAt: addedAt ?? this.addedAt,
      propertyCount: propertyCount ?? this.propertyCount,
    );
  }
}
