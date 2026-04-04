import 'package:to_let/core/entities/property.dart';
import 'package:to_let/core/enums/comparison_verdict.dart';

enum DiffDirection { aWins, bWins, same, ambiguous }

class FieldDiff {
  final String label;
  final String? valueA;
  final String? valueB;
  final DiffDirection direction;
  final String? annotation; // e.g. "₹17k less", "3× rent"

  const FieldDiff({
    required this.label,
    this.valueA,
    this.valueB,
    required this.direction,
    this.annotation,
  });

  bool get isDifferent => direction != DiffDirection.same;
  bool get hasData => valueA != null || valueB != null;
  bool get aIsBetter => direction == DiffDirection.aWins;
  bool get bIsBetter => direction == DiffDirection.bWins;

  factory FieldDiff.fromInt(
    String label,
    int? a,
    int? b, {
    required bool lowerIsBetter,
    String? Function(int a, int b)? annotate,
  }) {
    if (a == null && b == null) {
      return FieldDiff(label: label, direction: DiffDirection.ambiguous);
    }
    final dir = a == b
        ? DiffDirection.same
        : (a ?? 999999999) < (b ?? 999999999)
            ? (lowerIsBetter ? DiffDirection.aWins : DiffDirection.bWins)
            : (lowerIsBetter ? DiffDirection.bWins : DiffDirection.aWins);
    return FieldDiff(
      label: label,
      valueA: a?.toString(),
      valueB: b?.toString(),
      direction: dir,
      annotation: (a != null && b != null) ? annotate?.call(a, b) : null,
    );
  }

  factory FieldDiff.fromBool(String label, bool? a, bool? b) {
    final dir = a == b
        ? DiffDirection.same
        : (a == true ? DiffDirection.aWins : DiffDirection.bWins);
    return FieldDiff(
      label: label,
      valueA: a == null ? null : (a ? 'Yes' : 'No'),
      valueB: b == null ? null : (b ? 'Yes' : 'No'),
      direction: dir,
    );
  }

  factory FieldDiff.fromString(String label, String? a, String? b) {
    return FieldDiff(
      label: label,
      valueA: a,
      valueB: b,
      direction: a == b ? DiffDirection.same : DiffDirection.ambiguous,
    );
  }

  factory FieldDiff.fromDouble(
    String label,
    double? a,
    double? b, {
    required bool lowerIsBetter,
    int decimals = 1,
  }) {
    if (a == null && b == null) {
      return FieldDiff(label: label, direction: DiffDirection.ambiguous);
    }
    final dir = a == b
        ? DiffDirection.same
        : (a ?? double.infinity) < (b ?? double.infinity)
            ? (lowerIsBetter ? DiffDirection.aWins : DiffDirection.bWins)
            : (lowerIsBetter ? DiffDirection.bWins : DiffDirection.aWins);
    return FieldDiff(
      label: label,
      valueA: a?.toStringAsFixed(decimals),
      valueB: b?.toStringAsFixed(decimals),
      direction: dir,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

enum NoteTarget { propertyA, propertyB, both }

class ComparisonNote {
  final String id;
  final String comparisonId;
  final String text;
  final NoteTarget target;
  final DateTime createdAt;

  const ComparisonNote({
    required this.id,
    required this.comparisonId,
    required this.text,
    required this.target,
    required this.createdAt,
  });
}

// ─────────────────────────────────────────────────────────────────────────────

class PropertyComparison {
  final String id;
  final String propertyAId;
  final String propertyBId;
  final List<ComparisonNote> notes;
  final ComparisonVerdict? verdict;
  final DateTime createdAt;

  const PropertyComparison({
    required this.id,
    required this.propertyAId,
    required this.propertyBId,
    this.notes = const [],
    this.verdict,
    required this.createdAt,
  });

  /// Computes field-by-field diff between two properties.
  /// Only rows where at least one value is non-null are included.
  static List<FieldDiff> computeDiff(Property a, Property b) =>
      [
        FieldDiff.fromInt(
          'Rent',
          a.financials.rentMonthly,
          b.financials.rentMonthly,
          lowerIsBetter: true,
          annotate: (av, bv) {
            final diff = (bv - av).abs();
            return av < bv ? '₹${_fmt(diff)} less' : '₹${_fmt(diff)} more';
          },
        ),
        FieldDiff.fromInt(
          'Deposit',
          a.financials.deposit,
          b.financials.deposit,
          lowerIsBetter: true,
          annotate: (av, bv) {
            final ar = a.financials.depositMonths;
            final br = b.financials.depositMonths;
            if (ar != null && br != null && ar != br) {
              return av < bv ? '$ar× rent' : '$br× rent';
            }
            return null;
          },
        ),
        FieldDiff.fromInt(
          'Maintenance',
          a.financials.maintenance,
          b.financials.maintenance,
          lowerIsBetter: true,
        ),
        FieldDiff.fromDouble(
          'Distance',
          a.distanceKm,
          b.distanceKm,
          lowerIsBetter: true,
        ),
        FieldDiff.fromInt(
          'Floor',
          a.floorNumber,
          b.floorNumber,
          lowerIsBetter: false,
        ),
        FieldDiff.fromBool('Parking', a.amenities.hasParking, b.amenities.hasParking),
        FieldDiff.fromBool('Power backup', a.amenities.hasPowerBackup, b.amenities.hasPowerBackup),
        FieldDiff.fromBool('CCTV', a.amenities.hasCctv, b.amenities.hasCctv),
        FieldDiff.fromBool('Pet friendly', a.amenities.isPetFriendly, b.amenities.isPetFriendly),
        FieldDiff.fromString('Furnishing', a.amenities.furnishing, b.amenities.furnishing),
        FieldDiff.fromString('Facing', a.amenities.facing, b.amenities.facing),
        FieldDiff.fromString('Source', a.source.name, b.source.name),
      ].where((d) => d.hasData).toList();

  /// Returns 'A', 'B', or null if tied.
  static String? recommend(List<FieldDiff> diffs) {
    int aScore = 0, bScore = 0;
    for (final d in diffs) {
      if (d.direction == DiffDirection.aWins) aScore++;
      if (d.direction == DiffDirection.bWins) bScore++;
    }
    if (aScore == bScore) return null;
    return aScore > bScore ? 'A' : 'B';
  }

  PropertyComparison copyWith({
    List<ComparisonNote>? notes,
    ComparisonVerdict? verdict,
  }) {
    return PropertyComparison(
      id: id,
      propertyAId: propertyAId,
      propertyBId: propertyBId,
      notes: notes ?? this.notes,
      verdict: verdict ?? this.verdict,
      createdAt: createdAt,
    );
  }

  static String _fmt(int n) => n >= 100000
      ? '${(n / 100000).toStringAsFixed(1)}L'
      : n >= 1000
          ? '${(n / 1000).round()}k'
          : n.toString();
}
