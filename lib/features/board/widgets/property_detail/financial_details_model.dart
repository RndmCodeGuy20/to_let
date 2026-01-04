import 'dart:convert';

import 'package:to_let/core/utils/app_logger.dart';

/// Model for property financial details
class FinancialDetails {
  final double rent;
  final double deposit;
  final double maintenance;
  final double miscellaneous;

  const FinancialDetails({
    this.rent = 0,
    this.deposit = 0,
    this.maintenance = 0,
    this.miscellaneous = 0,
  });

  double get total => rent + deposit + maintenance + miscellaneous;

  Map<String, dynamic> toJson() {
    return {
      'rent': rent,
      'deposit': deposit,
      'maintenance': maintenance,
      'miscellaneous': miscellaneous,
    };
  }

  factory FinancialDetails.fromJson(Map<String, dynamic> json) {
    return FinancialDetails(
      rent: (json['rent'] as num?)?.toDouble() ?? 0,
      deposit: (json['deposit'] as num?)?.toDouble() ?? 0,
      maintenance: (json['maintenance'] as num?)?.toDouble() ?? 0,
      miscellaneous: (json['miscellaneous'] as num?)?.toDouble() ?? 0,
    );
  }

  /// Parse from JSON string
  static FinancialDetails? fromJsonString(String? jsonString) {
    AppLogger.debug('Parsing FinancialDetails from JSON string: $jsonString');
    if (jsonString == null || jsonString.isEmpty) return null;
    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return FinancialDetails.fromJson(json);
    } catch (e) {
      return null;
    }
  }

  /// Convert to JSON string
  String toJsonString() {
    return jsonEncode(toJson());
  }

  FinancialDetails copyWith({
    double? rent,
    double? deposit,
    double? maintenance,
    double? miscellaneous,
  }) {
    return FinancialDetails(
      rent: rent ?? this.rent,
      deposit: deposit ?? this.deposit,
      maintenance: maintenance ?? this.maintenance,
      miscellaneous: miscellaneous ?? this.miscellaneous,
    );
  }
}
