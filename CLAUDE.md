# to_let — Master Development Brief for Claude Code

> Read this file at the start of every session. Do not skip sections.
> This is the single source of truth for architecture, design, and implementation.

---

## 0. Project Overview

**to_let** is a personal house-hunting Flutter app. The user photographs "To Let" signs,
extracts owner contact info via on-device OCR, organises properties on a Kanban board,
tracks broker relationships, and compares shortlisted properties side-by-side.

**Primary goals of this rewrite:**
- Fix broken data extraction states (UUID titles, ₹0 fields, missing phone numbers)
- Replace the generic Material 3 look with a strong dark design system
- Add gesture-driven interactions (swipe to shortlist/reject, long-press compare)
- Add broker grouping and property comparison with diff + notes
- Make every animation intentional, every empty state informative

**Non-goals:** No remote backend, no auth, no cloud sync. Local-first forever.

---

## 1. Tech Stack

| Concern | Package |
|---|---|
| Framework | Flutter 3.10+, Dart 3+ |
| State management | flutter_bloc + equatable |
| Dependency injection | get_it |
| Database | drift (SQLite) |
| Navigation | go_router |
| OCR | google_mlkit_text_recognition |
| Camera | camera + image_picker |
| Location | geolocator + geocoding |
| HTTP | dio |
| Logging | logger |
| IDs | uuid |
| Drag & drop | reorderables |
| Call/maps | url_launcher |
| Permissions | permission_handler |
| Fonts | Gilroy (existing), JetBrains Mono (add to pubspec) |

---

## 2. Project Structure

```
lib/
├── app/
│   ├── app.dart                  # MaterialApp.router root
│   ├── router.dart               # GoRouter config + custom transitions
│   └── di.dart                   # GetIt registrations
├── core/
│   ├── entities/                 # Pure domain entities (no Flutter deps)
│   │   ├── property.dart
│   │   ├── broker.dart
│   │   ├── property_comparison.dart
│   │   └── call_log_entry.dart
│   ├── models/                   # Drift table models + mappers
│   ├── enums/
│   │   ├── kanban_status.dart
│   │   ├── property_type.dart
│   │   ├── property_source.dart
│   │   ├── call_outcome.dart
│   │   ├── comparison_verdict.dart
│   │   └── broker_reliability.dart
│   ├── repositories/
│   │   ├── property_repository.dart       # interface
│   │   ├── property_repository_impl.dart  # Drift impl
│   │   ├── broker_repository.dart
│   │   ├── broker_repository_impl.dart
│   │   ├── comparison_repository.dart
│   │   └── comparison_repository_impl.dart
│   ├── datasources/
│   │   ├── app_database.dart      # Drift database class
│   │   └── app_database.g.dart    # generated
│   ├── errors/
│   │   └── failures.dart
│   └── utils/
│       ├── phone_extractor.dart   # regex phone extraction from OCR text
│       ├── address_resolver.dart  # reverse geocode + fallback
│       └── distance_calculator.dart
├── features/
│   ├── splash/
│   │   └── presentation/
│   │       └── splash_screen.dart
│   ├── capture/
│   │   ├── presentation/
│   │   │   ├── capture_screen.dart
│   │   │   ├── extraction_review_sheet.dart  # NEW: review OCR results
│   │   │   └── widgets/
│   │   │       ├── camera_viewfinder.dart
│   │   │       ├── extraction_result_card.dart  # NEW
│   │   │       └── manual_edit_field.dart        # NEW
│   │   ├── domain/
│   │   │   └── ocr_service.dart
│   │   └── data/
│   │       └── ocr_service_impl.dart
│   ├── board/
│   │   ├── screens/
│   │   │   └── board_screen.dart
│   │   ├── widgets/
│   │   │   ├── property_card.dart         # rebuilt
│   │   │   ├── kanban_column.dart         # rebuilt
│   │   │   ├── column_indicator.dart      # NEW: dot indicators
│   │   │   ├── compare_bar.dart           # NEW: sticky bottom bar
│   │   │   ├── broker_group_header.dart   # NEW
│   │   │   └── swipe_action_bg.dart       # NEW: behind dismissible
│   │   ├── bloc/
│   │   │   ├── board_bloc.dart
│   │   │   ├── board_event.dart
│   │   │   └── board_state.dart
│   │   └── utils/
│   │       └── board_utils.dart
│   ├── property_detail/           # NEW feature folder
│   │   ├── presentation/
│   │   │   ├── property_detail_sheet.dart  # DraggableScrollableSheet
│   │   │   └── widgets/
│   │   │       ├── photo_strip.dart
│   │   │       ├── financial_section.dart
│   │   │       ├── owner_section.dart
│   │   │       ├── call_log_section.dart
│   │   │       └── status_section.dart
│   │   └── bloc/
│   │       ├── detail_bloc.dart
│   │       ├── detail_event.dart
│   │       └── detail_state.dart
│   ├── broker/                    # NEW feature folder
│   │   ├── presentation/
│   │   │   ├── broker_list_screen.dart
│   │   │   └── widgets/
│   │   │       ├── broker_group_tile.dart
│   │   │       └── broker_prop_row.dart
│   │   └── bloc/
│   │       ├── broker_bloc.dart
│   │       ├── broker_event.dart
│   │       └── broker_state.dart
│   └── comparison/                # NEW feature folder
│       ├── presentation/
│       │   ├── comparison_screen.dart
│       │   └── widgets/
│       │       ├── diff_table.dart
│       │       ├── diff_row.dart
│       │       ├── comparison_notes.dart
│       │       └── verdict_chips.dart
│       └── bloc/
│           ├── comparison_bloc.dart
│           ├── comparison_event.dart
│           └── comparison_state.dart
└── design_system/
    ├── tokens/
    │   ├── app_colors.dart
    │   ├── app_typography.dart
    │   ├── app_spacing.dart
    │   └── app_radius.dart
    ├── animations/
    │   └── app_animations.dart
    ├── components/
    │   ├── app_card.dart           # base card widget
    │   ├── app_badge.dart          # status/type pills
    │   ├── app_bottom_sheet.dart   # styled DraggableScrollableSheet base
    │   ├── app_text_field.dart
    │   ├── app_button.dart
    │   ├── empty_state.dart
    │   └── skeleton_loader.dart
    └── app_theme.dart
```

---

## 3. Design System Tokens

### 3.1 Colors — `lib/design_system/tokens/app_colors.dart`

```dart
import 'package:flutter/material.dart';
import 'package:to_let/core/enums/kanban_status.dart';

class AppColors {
  AppColors._();

  // ── Backgrounds
  static const bg          = Color(0xFF0F0F0E);
  static const surface     = Color(0xFF1A1A18);
  static const surfaceAlt  = Color(0xFF232320);
  static const surfaceHigh = Color(0xFF2C2C29);

  // ── Borders
  static const border      = Color(0xFF2E2E2A);
  static const borderSub   = Color(0xFF3A3A36);
  static const borderFocus = Color(0xFF5A5855);

  // ── Accent (warm sand — single accent)
  static const accent      = Color(0xFFC8B89A);
  static const accentMid   = Color(0xFF8C7D66);
  static const accentDim   = Color(0xFF3D3428);
  static const accentGlow  = Color(0x1AC8B89A);

  // ── Semantic
  static const positive    = Color(0xFF4CAF7D);
  static const positiveDim = Color(0xFF1A3D2B);
  static const warning     = Color(0xFFE8A838);
  static const warningDim  = Color(0xFF3D2D0E);
  static const danger      = Color(0xFFE05C5C);
  static const dangerDim   = Color(0xFF3D1A1A);
  static const info        = Color(0xFF6B8CBA);
  static const infoDim     = Color(0xFF1A2A3D);

  // ── Text
  static const textPrimary   = Color(0xFFF0EDE8);
  static const textSecondary = Color(0xFF8C8A84);
  static const textTertiary  = Color(0xFF5A5855);
  static const textDisabled  = Color(0xFF3A3A36);

  // ── Status colors (per KanbanStatus)
  static Color statusColor(KanbanStatus status) => switch (status) {
    KanbanStatus.lead        => const Color(0xFF7F77DD),
    KanbanStatus.contacted   => info,
    KanbanStatus.visited     => warning,
    KanbanStatus.shortlisted => positive,
    KanbanStatus.rejected    => danger,
    KanbanStatus.followUp    => const Color(0xFFE8733A),
  };

  static Color statusDimColor(KanbanStatus status) => switch (status) {
    KanbanStatus.lead        => const Color(0xFF2A2652),
    KanbanStatus.contacted   => infoDim,
    KanbanStatus.visited     => warningDim,
    KanbanStatus.shortlisted => positiveDim,
    KanbanStatus.rejected    => dangerDim,
    KanbanStatus.followUp    => const Color(0xFF3D2210),
  };

  // ── Source accent (left border on broker cards)
  static Color sourceAccent(PropertySource source) => switch (source) {
    PropertySource.broker  => warning,
    PropertySource.owner   => positive,
    PropertySource.unknown => borderSub,
  };
}
```

### 3.2 Typography — `lib/design_system/tokens/app_typography.dart`

```dart
import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static const _gilroy = 'Gilroy';
  static const _mono   = 'JetBrainsMono';

  static const display = TextStyle(
    fontFamily: _gilroy, fontSize: 28,
    fontWeight: FontWeight.w600, letterSpacing: -0.6,
    color: AppColors.textPrimary, height: 1.1,
  );
  static const heading = TextStyle(
    fontFamily: _gilroy, fontSize: 20,
    fontWeight: FontWeight.w600, letterSpacing: -0.4,
    color: AppColors.textPrimary, height: 1.2,
  );
  static const title = TextStyle(
    fontFamily: _gilroy, fontSize: 15,
    fontWeight: FontWeight.w500, letterSpacing: -0.2,
    color: AppColors.textPrimary, height: 1.3,
  );
  static const titleLarge = TextStyle(
    fontFamily: _gilroy, fontSize: 17,
    fontWeight: FontWeight.w600, letterSpacing: -0.3,
    color: AppColors.textPrimary, height: 1.2,
  );
  static const body = TextStyle(
    fontFamily: _gilroy, fontSize: 13,
    fontWeight: FontWeight.w400, letterSpacing: 0,
    color: AppColors.textSecondary, height: 1.5,
  );
  static const bodyMedium = TextStyle(
    fontFamily: _gilroy, fontSize: 13,
    fontWeight: FontWeight.w500, letterSpacing: 0,
    color: AppColors.textPrimary, height: 1.5,
  );
  static const caption = TextStyle(
    fontFamily: _gilroy, fontSize: 11,
    fontWeight: FontWeight.w500, letterSpacing: 0.04,
    color: AppColors.textTertiary, height: 1.4,
  );
  static const label = TextStyle(
    fontFamily: _gilroy, fontSize: 10,
    fontWeight: FontWeight.w600, letterSpacing: 0.08,
    color: AppColors.textTertiary, height: 1.3,
  );
  static const mono = TextStyle(
    fontFamily: _mono, fontSize: 12,
    fontWeight: FontWeight.w400, letterSpacing: 0,
    color: AppColors.textSecondary, height: 1.4,
  );
  static const monoSmall = TextStyle(
    fontFamily: _mono, fontSize: 10,
    fontWeight: FontWeight.w400, letterSpacing: 0,
    color: AppColors.textTertiary, height: 1.4,
  );
}
```

### 3.3 Spacing — `lib/design_system/tokens/app_spacing.dart`

```dart
class AppSpacing {
  AppSpacing._();
  static const double xs   = 4;
  static const double sm   = 8;
  static const double md   = 12;
  static const double lg   = 16;
  static const double xl   = 24;
  static const double xxl  = 32;
  static const double xxxl = 48;
}
```

### 3.4 Radius — `lib/design_system/tokens/app_radius.dart`

```dart
import 'package:flutter/material.dart';

class AppRadius {
  AppRadius._();
  static const sm   = Radius.circular(6);
  static const md   = Radius.circular(10);
  static const lg   = Radius.circular(14);
  static const xl   = Radius.circular(18);
  static const xxl  = Radius.circular(24);
  static const pill = Radius.circular(999);

  static const borderSm   = BorderRadius.all(sm);
  static const borderMd   = BorderRadius.all(md);
  static const borderLg   = BorderRadius.all(lg);
  static const borderXl   = BorderRadius.all(xl);
  static const borderPill = BorderRadius.all(pill);
}
```

### 3.5 Animations — `lib/design_system/animations/app_animations.dart`

```dart
import 'package:flutter/material.dart';

class AppAnimations {
  AppAnimations._();

  // ── Durations
  static const instant  = Duration(milliseconds: 80);
  static const fast     = Duration(milliseconds: 160);
  static const normal   = Duration(milliseconds: 260);
  static const slow     = Duration(milliseconds: 400);
  static const dramatic = Duration(milliseconds: 600);

  // ── Curves
  static const snap    = Curves.easeOutCubic;
  static const spring  = Curves.elasticOut;
  static const settle  = Curves.easeInOutCubic;
  static const reveal  = Curves.easeOutQuart;
  static const retract = Curves.easeInQuart;

  // ── Page transition
  static Widget fadeSlideIn({
    required Widget child,
    required Animation<double> animation,
    Offset begin = const Offset(0, 0.03),
  }) =>
      FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: snap),
        child: SlideTransition(
          position: Tween(begin: begin, end: Offset.zero)
              .animate(CurvedAnimation(parent: animation, curve: snap)),
          child: child,
        ),
      );

  // ── Staggered list item — wrap each item with index * 40ms delay
  static Widget staggeredItem({
    required Widget child,
    required int index,
    required AnimationController controller,
  }) {
    final delay = index * 0.05;
    final animation = CurvedAnimation(
      parent: controller,
      curve: Interval(delay.clamp(0.0, 0.8), (delay + 0.4).clamp(0.0, 1.0),
          curve: snap),
    );
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.04), end: Offset.zero)
            .animate(animation),
        child: child,
      ),
    );
  }
}
```

### 3.6 Theme — `lib/design_system/app_theme.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'tokens/app_colors.dart';
import 'tokens/app_typography.dart';
import 'tokens/app_spacing.dart';
import 'tokens/app_radius.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      surface: AppColors.surface,
      primary: AppColors.accent,
      secondary: AppColors.accentMid,
      error: AppColors.danger,
    ),
    fontFamily: 'Gilroy',
    textTheme: const TextTheme(
      displayLarge: AppTypography.display,
      headlineMedium: AppTypography.heading,
      titleMedium: AppTypography.title,
      bodyMedium: AppTypography.body,
      labelSmall: AppTypography.caption,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      titleTextStyle: AppTypography.heading,
      iconTheme: IconThemeData(color: AppColors.textPrimary, size: 20),
    ),
    cardTheme: CardTheme(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.borderLg,
        side: const BorderSide(color: AppColors.border, width: 0.5),
      ),
      margin: EdgeInsets.zero,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.border,
      thickness: 0.5,
      space: 0,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      modalBackgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: AppRadius.xl),
      ),
      dragHandleColor: AppColors.borderSub,
      dragHandleSize: Size(40, 4),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(builders: {}),
  );
}
```

---

## 4. Data Models

### 4.1 Enums

```dart
// lib/core/enums/kanban_status.dart
enum KanbanStatus { lead, contacted, visited, shortlisted, rejected, followUp }

extension KanbanStatusX on KanbanStatus {
  String get label => switch (this) {
    KanbanStatus.lead        => 'Lead',
    KanbanStatus.contacted   => 'Contacted',
    KanbanStatus.visited     => 'Visited',
    KanbanStatus.shortlisted => 'Shortlisted',
    KanbanStatus.rejected    => 'Rejected',
    KanbanStatus.followUp    => 'Follow up',
  };
}

// lib/core/enums/property_type.dart
enum PropertyType { bhk1, bhk2, bhk3, bhk4plus, independent, unknown }

extension PropertyTypeX on PropertyType {
  String get label => switch (this) {
    PropertyType.bhk1        => '1 BHK',
    PropertyType.bhk2        => '2 BHK',
    PropertyType.bhk3        => '3 BHK',
    PropertyType.bhk4plus    => '4+ BHK',
    PropertyType.independent => 'Independent',
    PropertyType.unknown     => 'Unknown',
  };
}

// lib/core/enums/property_source.dart
enum PropertySource { owner, broker, unknown }

// lib/core/enums/call_outcome.dart
enum CallOutcome { connected, voicemail, noAnswer, busy }

extension CallOutcomeX on CallOutcome {
  String get label => switch (this) {
    CallOutcome.connected => 'Connected',
    CallOutcome.voicemail => 'Voicemail',
    CallOutcome.noAnswer  => 'No answer',
    CallOutcome.busy      => 'Busy',
  };
}

// lib/core/enums/comparison_verdict.dart
enum ComparisonVerdict { aWins, bWins, stillDeciding, bothRejected }

// lib/core/enums/broker_reliability.dart
enum BrokerReliability { unknown, reliable, unreliable }
```

### 4.2 Core Entities

```dart
// lib/core/entities/property.dart
import 'package:latlong2/latlong.dart';

class Property {
  final String id;
  final String? brokerId;              // null = direct owner listing
  final LatLng coordinates;
  final String? resolvedAddress;       // from reverse geocode
  final String? neighborhood;          // locality fallback for card title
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

  const Property({
    required this.id,
    this.brokerId,
    required this.coordinates,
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
  });

  // Title fallback chain: neighborhood ?? resolvedAddress ?? 'Unknown area'
  // NEVER expose raw UUID as title
  String get displayTitle =>
      neighborhood?.isNotEmpty == true
          ? neighborhood!
          : resolvedAddress?.isNotEmpty == true
              ? resolvedAddress!
              : 'Unknown area';

  Property copyWith({...});
}

class OwnerContact {
  final String? name;
  final String phone;

  const OwnerContact({this.name, required this.phone});
}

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

  // Never return 0 — null means not entered
  int? get totalMonthly =>
      rentMonthly == null ? null : rentMonthly! + (maintenance ?? 0) + (miscellaneous ?? 0);

  int? get depositMonths =>
      (rentMonthly != null && deposit != null && rentMonthly! > 0)
          ? (deposit! / rentMonthly!).round()
          : null;
}

class PropertyAmenities {
  final bool? hasParking;
  final bool? hasPowerBackup;
  final bool? hasCctv;
  final bool? isPetFriendly;
  final String? facing;       // 'North', 'East', etc.
  final String? furnishing;   // 'Unfurnished', 'Semi-furnished', 'Furnished'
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
```

```dart
// lib/core/entities/broker.dart
class Broker {
  final String id;
  final String? name;
  final String phone;
  final BrokerReliability reliability;
  final String? notes;
  final DateTime addedAt;
  final int propertyCount;         // computed, not stored

  const Broker({
    required this.id,
    this.name,
    required this.phone,
    this.reliability = BrokerReliability.unknown,
    this.notes,
    required this.addedAt,
    this.propertyCount = 0,
  });

  String get displayName => name ?? 'Broker ${phone.substring(phone.length - 4)}';

  String get initials {
    if (name == null) return 'B';
    final parts = name!.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name![0].toUpperCase();
  }

  Broker copyWith({...});
}
```

```dart
// lib/core/entities/call_log_entry.dart
class CallLogEntry {
  final String id;
  final String propertyId;
  final DateTime calledAt;
  final CallOutcome outcome;
  final String? note;

  const CallLogEntry({
    required this.id,
    required this.propertyId,
    required this.calledAt,
    required this.outcome,
    this.note,
  });
}
```

```dart
// lib/core/entities/property_comparison.dart

enum DiffDirection { aWins, bWins, same, ambiguous }

class FieldDiff {
  final String label;
  final String? valueA;
  final String? valueB;
  final DiffDirection direction;
  final String? annotation;      // e.g. "₹17k less", "3× rent"

  const FieldDiff({
    required this.label,
    this.valueA,
    this.valueB,
    required this.direction,
    this.annotation,
  });

  bool get isDifferent  => direction != DiffDirection.same;
  bool get hasData      => valueA != null || valueB != null;
  bool get aIsBetter    => direction == DiffDirection.aWins;
  bool get bIsBetter    => direction == DiffDirection.bWins;

  // Factory constructors
  factory FieldDiff.fromInt(
    String label,
    int? a,
    int? b, {
    required bool lowerIsBetter,
    String Function(int a, int b)? annotate,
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

  // Diff is computed at runtime — never stored
  static List<FieldDiff> computeDiff(Property a, Property b) => [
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
          return av < bv ? '${ar}× rent' : '${br}× rent';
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
      annotate: (av, bv) => '${(bv - av).abs().toStringAsFixed(1)} km diff',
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

  // Auto-determine recommended property based on diffs
  // Returns 'A', 'B', or null if tied
  static String? recommend(List<FieldDiff> diffs) {
    int aScore = 0, bScore = 0;
    for (final d in diffs) {
      if (d.direction == DiffDirection.aWins) aScore++;
      if (d.direction == DiffDirection.bWins) bScore++;
    }
    if (aScore == bScore) return null;
    return aScore > bScore ? 'A' : 'B';
  }

  PropertyComparison copyWith({...});

  static String _fmt(int n) =>
      n >= 100000 ? '${(n / 100000).toStringAsFixed(1)}L'
      : n >= 1000 ? '${(n / 1000).round()}k'
      : n.toString();
}

class ComparisonNote {
  final String id;
  final String comparisonId;
  final String text;
  final NoteTarget target;   // propertyA, propertyB, both
  final DateTime createdAt;

  const ComparisonNote({
    required this.id,
    required this.comparisonId,
    required this.text,
    required this.target,
    required this.createdAt,
  });
}

enum NoteTarget { propertyA, propertyB, both }
```

---

## 5. BLoC Specifications

### 5.1 BoardBloc

```
Events:
  BoardLoaded                       # initial load from DB
  BoardPropertyMoved(id, newStatus) # drag/swipe changes status
  BoardPropertySelected(id)         # long press → compare mode
  BoardPropertyDeselected(id)
  BoardCompareCleared
  BoardPropertyDeleted(id)

States:
  BoardInitial
  BoardLoading
  BoardLoaded(
    propertiesByStatus: Map<KanbanStatus, List<Property>>,
    selectedIds: Set<String>,   # max 2 for comparison
    isSelectMode: bool,
  )
  BoardError(message)

Notes:
- propertiesByStatus is computed from the full list in the repo
- When selectedIds.length == 2, CompareBar becomes visible
- Swipe right → BoardPropertyMoved(id, KanbanStatus.shortlisted)
- Swipe left  → BoardPropertyMoved(id, KanbanStatus.rejected)
```

### 5.2 CaptureBloc

```
Events:
  CapturePhotoTaken(XFile photo)
  CaptureExtractionConfirmed(Property draft)
  CaptureExtractionEdited(field, value)
  CaptureReset

States:
  CaptureIdle
  CaptureProcessing       # OCR running
  CaptureReview(          # show ExtractionReviewSheet
    draft: Property,
    rawText: String,
  )
  CaptureSaving
  CaptureSaved(Property)
  CaptureError(message)

Pipeline order:
  1. Photo taken
  2. ML Kit text recognition runs
  3. PhoneExtractor.extract(rawText) → phone number(s)
  4. Geolocator.getCurrentPosition() → coordinates
  5. AddressResolver.resolve(coordinates) → resolvedAddress + neighborhood
  6. Construct Property draft with ExtractionConfidence
  7. Emit CaptureReview → user sees ExtractionReviewSheet
  8. User confirms or edits → CaptureExtractionConfirmed
  9. Save to DB → CaptureSaved
```

### 5.3 BrokerBloc

```
Events:
  BrokerLoadAll
  BrokerCreated(phone, name?)
  BrokerUpdated(Broker)
  BrokerDeleted(id)
  BrokerReliabilitySet(id, BrokerReliability)
  BrokerGroupToggled(id)   # collapse/expand

States:
  BrokerInitial
  BrokerLoaded(
    brokers: List<Broker>,
    propertiesByBroker: Map<String, List<Property>>,
    collapsedIds: Set<String>,
    directListings: List<Property>,
  )
  BrokerError(message)
```

### 5.4 ComparisonBloc

```
Events:
  ComparisonStarted(propertyAId, propertyBId)
  ComparisonNoteAdded(text, NoteTarget)
  ComparisonNoteDeleted(noteId)
  ComparisonVerdictSet(ComparisonVerdict)

States:
  ComparisonInitial
  ComparisonLoaded(
    comparison: PropertyComparison,
    propertyA: Property,
    propertyB: Property,
    diffs: List<FieldDiff>,
    recommended: String?,    # 'A', 'B', or null
  )
  ComparisonError(message)
```

### 5.5 DetailBloc

```
Events:
  DetailOpened(propertyId)
  DetailStatusChanged(KanbanStatus)
  DetailCallLogged(CallOutcome, note?)
  DetailFieldUpdated(field, value)
  DetailClosed

States:
  DetailInitial
  DetailLoaded(
    property: Property,
    broker: Broker?,         # null if direct owner
    distanceKm: double?,
  )
  DetailError(message)
```

---

## 6. UI Specifications

### 6.1 PropertyCard

Three card states based on `ExtractionConfidence`:

**Normal state:**
- bg: `AppColors.surface`
- border: `AppColors.border` 0.5px
- Left accent border (3px): `AppColors.sourceAccent(property.source)`
- Top row: type badge + distance pill
- Title: `AppTypography.titleLarge`, `property.displayTitle`
- Address row: pin icon + truncated address, `AppTypography.body`
- Bottom row: rent pill (if present) + captured-ago pill + status dot
- Broker listings: amber left border + small "Broker" badge

**Extraction-failed state** (confidence.hasAnyIssue == true):
- bg: very subtle warm tint `Color(0xFF1E1A15)`
- border: `AppColors.warning` 0.5px
- Shows normal content PLUS a bottom hint row:
  - phone missing → "Phone not extracted — tap to fix"
  - address missing → "Address unresolved"
- Hint row: warning icon + `AppTypography.caption` in `AppColors.warning`

**Loading-skeleton state:**
- Shimmer animation on placeholder rects
- Use `SkeletonLoader` component from design_system/components/

**Gestures:**
- `Dismissible` wrapping
  - Direction.endToStart (swipe left) → reject → red `SwipeActionBg`
  - Direction.startToEnd (swipe right) → shortlist → green `SwipeActionBg`
  - `confirmDismiss`: show action colour for 200ms before committing
- `GestureDetector` `onLongPress` → `BoardPropertySelected` event
  - On long press: card scales to 0.97 with `AnimatedScale`, checkbox appears
- `onTap` → open `PropertyDetailSheet`

**Multi-select state:**
- Checkbox appears in top-right with `AnimatedOpacity`
- Card gets `AppColors.accent` border when selected
- `AnimatedContainer` for border color transition

### 6.2 Board Screen

Layout:
- Horizontal `PageView` (not a horizontal scroll ListView)
- Each page is one `KanbanColumn` at full viewport height
- `ColumnIndicator` at top: dots for each column, active dot uses `AppColors.statusColor(status)`
- Column name + animated count badge in column header
- FAB bottom-right: camera icon, opens capture flow
- `CompareBar` at bottom: slides up with `AnimatedSlide` when `selectedIds.length > 0`

`CompareBar`:
- Height 72px, bg `AppColors.surfaceAlt`, top border `AppColors.border`
- Left: "{n} selected" text
- Right: "Compare →" button — only enabled when exactly 2 selected
- Slides in/out with `AnimatedSlide(offset: Offset(0, isVisible ? 0 : 1))`

### 6.3 Property Detail Sheet

- Opens as `DraggableScrollableSheet` from board screen (not a new route)
- `minChildSize: 0.5`, `initialChildSize: 0.65`, `maxChildSize: 1.0`
- Snap points: [0.0, 0.65, 1.0]
- Drag handle at top
- Sections (scroll within sheet):
  1. Photo strip — `PageView`, height 180, `Hero` animation from card thumbnail
  2. Title + address + distance pill
  3. Status row — horizontal chip row, tap to change status
  4. Financial details — show "not entered" for null values, never ₹0
  5. Amenities row — parking, backup, CCTV as icon+text chips
  6. Owner section — avatar, name/phone, Call button
  7. Call log — timestamped entries, outcome color dot
  8. Notes — editable text area

### 6.4 Broker Group View

- Replaces the flat property list with grouped view
- Section headers: "Brokers" and "Direct owners"
- Each broker is a collapsible `BrokerGroupTile`:
  - Header: initials avatar circle, name, phone, property count, reliability badge, chevron
  - Chevron rotates 90° on expand with `TweenAnimationBuilder`
  - Body: list of `BrokerPropRow` items
  - `AnimatedContainer` height transition for expand/collapse
- Each `BrokerPropRow`: type badge, truncated address, rent, compare checkbox
- "Direct owners" is a single non-collapsible group

### 6.5 Comparison Screen

- Full-screen route (not a sheet)
- Fixed 3-column grid table: label col (80px) + prop A col (1fr) + prop B col (1fr)
- Column headers: property display title, type, optional "★ Recommended" badge
- Diff rows:
  - Match rows: `AppColors.surface` bg
  - Diff rows: `Color(0xFF241F14)` bg (warm tint), amber dot in label cell
  - Better cell: `AppColors.positive` text + small pill annotation
  - Worse cell: `AppColors.danger` text + small pill annotation
  - Ambiguous: both `AppColors.textSecondary`
- Below table:
  - `ComparisonNotes` section: notes list + add-note input
  - Each note has a color tag pill (A or B or Both) + text
  - `VerdictChips`: 4 options, active chip has `AppColors.surface` bg + `AppColors.accent` border

### 6.6 Capture Flow (ExtractionReviewSheet)

After OCR completes, before saving:
- Bottom sheet slides up over camera preview
- Header: "Review extraction"
- Three result rows (address, phone, rent):
  - Green checkmark row if extracted
  - Red X row if failed — shows `ManualEditField` inline
- "Confirm & save" button at bottom
- "Retake" text button
- This is the only place the user can fix missing data before the property is created

---

## 7. Gesture Conventions (enforce across all sessions)

| Gesture | Target | Action |
|---|---|---|
| Swipe right | PropertyCard | Move to Shortlisted |
| Swipe left | PropertyCard | Move to Rejected |
| Long press | PropertyCard | Enter multi-select mode |
| Tap | PropertyCard | Open PropertyDetailSheet |
| Tap | BrokerGroupTile header | Collapse/expand group |
| Drag | PropertyCard (in column) | Reorder within column |
| Pull down | PropertyDetailSheet | Dismiss |
| Tap status chip | PropertyDetailSheet | Change status |
| Tap call button | Owner section | Launch phone dialer |

---

## 8. Animation Conventions (enforce across all sessions)

| Scenario | Animation | Duration | Curve |
|---|---|---|---|
| Screen/page enter | fadeSlideIn (Offset 0, 0.03) | normal (260ms) | snap |
| Sheet entry | SlideTransition from bottom | slow (400ms) | reveal |
| Sheet dismiss | SlideTransition to bottom | fast (160ms) | retract |
| Card swipe reveal | Color fade behind card | fast (160ms) | snap |
| Status chip change | AnimatedContainer color | fast (160ms) | snap |
| Broker expand/collapse | AnimatedContainer height | normal (260ms) | settle |
| Chevron rotation | TweenAnimationBuilder 0→π/2 | normal (260ms) | settle |
| Compare bar slide | AnimatedSlide Y 0→1 | normal (260ms) | snap |
| Count badge change | AnimatedSwitcher fade | fast (160ms) | snap |
| Card appear in list | staggeredItem (index × 40ms) | slow (400ms) | snap |
| Long press select | AnimatedScale 1.0→0.97 | instant (80ms) | snap |
| Checkbox appear | AnimatedOpacity 0→1 | fast (160ms) | snap |
| Shortlist pulse | 1.0→1.05→1.0 scale | normal (260ms) | spring |
| Page indicator dot | AnimatedContainer width | fast (160ms) | snap |

---

## 9. Coding Rules (enforce in every session)

1. **Never hardcode colors, spacing, font sizes or radii in widget files** — always use `AppColors.*`, `AppSpacing.*`, `AppTypography.*`, `AppRadius.*`
2. **Never use `MaterialPageRoute`** — all navigation via GoRouter with custom transitions using `AppAnimations.fadeSlideIn`
3. **Never show ₹0** — null check every financial field. Null → show "not entered" in `AppTypography.caption` with `AppColors.textTertiary`
4. **Never show UUID as title** — always use `property.displayTitle` which has the fallback chain
5. **Never create `AnimationController` in `build()`** — use `SingleTickerProviderStateMixin` or `AnimatedWidget` subclass
6. **ExtractionConfidence gate** — before rendering financial section, check `confidence.isComplete`. If false, show extraction-failed state on card
7. **Null safety strict** — never use `!` outside of tests unless preceded by explicit null check
8. **All cards** use `AppColors.surface` bg + `AppColors.border` 0.5px border + `AppRadius.borderLg`
9. **Broker cards** get `AppColors.warning` left accent border (3px wide `BorderSide` on left only, `borderRadius: BorderRadius.zero`)
10. **`flutter analyze` must pass with zero errors** before committing any session's work
11. **Keep BLoC events and states immutable** — use `copyWith` pattern, never mutate state
12. **Repository interfaces in `core/repositories/`** — implementations never imported directly in BLoCs
13. **One `BuildContext` use per method** — don't use `context` across async gaps without `mounted` check

---

## 10. Drift Database Schema

```dart
// lib/core/datasources/app_database.dart
// Tables needed:

@DataClassName('PropertyRow')
class Properties extends Table {
  TextColumn get id            => text()();
  TextColumn get brokerId      => text().nullable()();
  RealColumn get latitude      => real()();
  RealColumn get longitude     => real()();
  TextColumn get resolvedAddress => text().nullable()();
  TextColumn get neighborhood  => text().nullable()();
  IntColumn  get type          => intEnum<PropertyType>()();
  IntColumn  get source        => intEnum<PropertySource>()();
  TextColumn get photoUris     => text().withDefault(const Constant('[]'))(); // JSON array
  TextColumn get ownerName     => text().nullable()();
  TextColumn get ownerPhone    => text().nullable()();
  IntColumn  get rentMonthly   => integer().nullable()();
  IntColumn  get deposit       => integer().nullable()();
  IntColumn  get maintenance   => integer().nullable()();
  IntColumn  get miscellaneous => integer().nullable()();
  BoolColumn get hasParking    => boolean().nullable()();
  BoolColumn get hasPowerBackup => boolean().nullable()();
  BoolColumn get hasCctv       => boolean().nullable()();
  BoolColumn get isPetFriendly => boolean().nullable()();
  TextColumn get facing        => text().nullable()();
  TextColumn get furnishing    => text().nullable()();
  IntColumn  get balconies     => integer().nullable()();
  IntColumn  get status        => intEnum<KanbanStatus>()();
  IntColumn  get floorNumber   => integer().nullable()();
  BoolColumn get addressResolved => boolean().withDefault(const Constant(false))();
  BoolColumn get phoneExtracted  => boolean().withDefault(const Constant(false))();
  BoolColumn get rentExtracted   => boolean().withDefault(const Constant(false))();
  DateTimeColumn get capturedAt  => dateTime()();
  DateTimeColumn get lastContactedAt => dateTime().nullable()();
  TextColumn get notes         => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BrokerRow')
class Brokers extends Table {
  TextColumn  get id          => text()();
  TextColumn  get name        => text().nullable()();
  TextColumn  get phone       => text()();
  IntColumn   get reliability => intEnum<BrokerReliability>()();
  TextColumn  get notes       => text().nullable()();
  DateTimeColumn get addedAt  => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CallLogRow')
class CallLogs extends Table {
  TextColumn  get id          => text()();
  TextColumn  get propertyId  => text().references(Properties, #id)();
  IntColumn   get outcome     => intEnum<CallOutcome>()();
  TextColumn  get note        => text().nullable()();
  DateTimeColumn get calledAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ComparisonRow')
class Comparisons extends Table {
  TextColumn  get id          => text()();
  TextColumn  get propertyAId => text().references(Properties, #id)();
  TextColumn  get propertyBId => text().references(Properties, #id)();
  IntColumn   get verdict     => intEnum<ComparisonVerdict>().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ComparisonNoteRow')
class ComparisonNotes extends Table {
  TextColumn  get id           => text()();
  TextColumn  get comparisonId => text().references(Comparisons, #id)();
  TextColumn  get text         => text()();
  IntColumn   get target       => intEnum<NoteTarget>()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// Indexes to create:
// - Properties.status
// - Properties.brokerId
// - Properties.capturedAt
// - CallLogs.propertyId
// - ComparisonNotes.comparisonId
```

---

## 11. Known Issues to Fix (do these first in Phase 1)

| Issue | Root cause | Fix |
|---|---|---|
| UUID shown as card title | No fallback in PropertyCard | Use `property.displayTitle` getter |
| ₹0 in financial fields | No null check before render | Null-safe render with "not entered" |
| "No idea" as title | OCR failed, no fallback | Same as UUID fix |
| Missing phone shows nothing | No ExtractionConfidence check | Add confidence gate to card |
| Broker listings indistinct from owner | No visual differentiation | Amber left border + broker badge |

---

## 12. Phased Execution Plan

### Phase 0 — Foundation (do in a single session)
**Goal:** Everything compiles with new design system. Zero behavior changes.

```
Tasks:
  1. Create lib/design_system/tokens/ with all 4 token files
  2. Create lib/design_system/animations/app_animations.dart
  3. Update app_theme.dart to use AppTheme.dark
  4. Create all enums in lib/core/enums/
  5. Create all entities in lib/core/entities/
  6. Run: flutter analyze
  7. Commit: "chore: design system foundation + entities"
```

---

### Phase 1 — Database & Repositories (1–2 sessions)
**Goal:** All data models persisted correctly, existing data migrated.

```
Tasks:
  1. Rewrite Drift tables per schema in section 10
  2. Write migration from existing schema to new schema
  3. Implement PropertyRepositoryImpl with all needed queries
  4. Implement BrokerRepositoryImpl
  5. Implement ComparisonRepositoryImpl
  6. Update di.dart with new registrations
  7. Write unit tests for FieldDiff.computeDiff
  8. Write unit tests for property.displayTitle fallback chain
  9. Run: flutter test && flutter analyze
 10. Commit: "feat: new drift schema + repositories"
```

---

### Phase 2 — Fix Critical Bugs (1 session)
**Goal:** No UUID titles, no ₹0, no silent extraction failures.

```
Tasks:
  1. Rebuild PropertyCard with 3 states (normal/failed/skeleton)
  2. Use property.displayTitle everywhere — no direct id access in UI
  3. All financial renders null-check before display
  4. ExtractionConfidence gate on financial section
  5. Broker card gets amber left border + "Broker" badge
  6. Run: flutter analyze
  7. Commit: "fix: card states, extraction confidence, display titles"
```

---

### Phase 3 — Board Screen Redesign (1–2 sessions)
**Goal:** Dark theme, horizontal PageView columns, gesture-driven cards.

```
Tasks:
  1. Apply AppTheme.dark globally
  2. Rebuild board screen as horizontal PageView
  3. Add ColumnIndicator dots at top of board
  4. Rebuild KanbanColumn with dark styling
  5. Add swipe gestures to PropertyCard (Dismissible)
  6. Add long-press multi-select + checkbox appearance
  7. Add CompareBar sliding up from bottom
  8. Add staggered entry animation on column load
  9. Run: flutter analyze
 10. Commit: "feat: board screen redesign with gestures"
```

---

### Phase 4 — Property Detail Sheet (1 session)
**Goal:** Detail as DraggableScrollableSheet, full sections, call log.

```
Tasks:
  1. Create DetailBloc
  2. Build PropertyDetailSheet as DraggableScrollableSheet
  3. Photo strip with Hero animation
  4. All detail sections per spec in section 6.3
  5. Call log section with outcome colors
  6. Status chips that dispatch DetailStatusChanged
  7. Call button opens phone dialer via url_launcher
  8. Run: flutter analyze
  9. Commit: "feat: property detail sheet"
```

---

### Phase 5 — Broker Grouping (1 session)
**Goal:** Properties grouped by broker, collapsible, with compare checkboxes.

```
Tasks:
  1. Create BrokerBloc
  2. Build broker view as separate screen or board tab
  3. BrokerGroupTile with collapse/expand animation
  4. BrokerPropRow with compare checkbox
  5. "Direct owners" group for null-brokerId properties
  6. BrokerReliability badge on header
  7. Run: flutter analyze
  8. Commit: "feat: broker grouping view"
```

---

### Phase 6 — Comparison Screen (1 session)
**Goal:** Side-by-side diff, comparison notes, verdict.

```
Tasks:
  1. Create ComparisonBloc
  2. Build ComparisonScreen (full-screen route)
  3. Diff table with match/diff row highlighting
  4. Better/worse cell coloring
  5. Annotation pills on diff rows
  6. ComparisonNotes with color-tagged entries
  7. VerdictChips at bottom
  8. "★ Recommended" auto-badge on winning column
  9. Run: flutter analyze
 10. Commit: "feat: comparison screen"
```

---

### Phase 7 — Capture Flow Polish (1 session)
**Goal:** ExtractionReviewSheet, visible extraction failures, fix-inline.

```
Tasks:
  1. Rebuild CaptureBloc with review state
  2. Build ExtractionReviewSheet
  3. Address/phone/rent result rows with check/X indicators
  4. ManualEditField for failed rows
  5. "Confirm & save" / "Retake" actions
  6. Transition animation from camera to review sheet
  7. Run: flutter analyze
  8. Commit: "feat: extraction review flow"
```

---

### Phase 8 — Animation & Polish Pass (1 session)
**Goal:** Every animation from section 8 is implemented.

```
Tasks:
  1. Staggered card entry on column load
  2. Status change pulse animation on shortlisted
  3. All AnimatedSwitcher count badges
  4. Sheet entry/dismiss timing audit
  5. Swipe confirmation color timing audit
  6. Page indicator dot transition
  7. Skeleton loaders on all async states
  8. Empty state widgets for empty columns
  9. Run: flutter analyze
 10. Commit: "polish: animation pass"
```

---

## 13. Session Templates

Copy-paste these as the opening prompt for each phase:

### Phase 0 session
```
Read CLAUDE.md fully before starting.
Implement Phase 0: design system foundation.
Create all files listed in section 2 under design_system/.
Use exact code from sections 3.1–3.6.
Do not change any existing features or screens.
Run flutter analyze at the end. Fix all errors before stopping.
```

### Phase 1 session
```
Read CLAUDE.md fully before starting.
Implement Phase 1: Drift schema and repositories.
Use the table definitions from section 10.
Write a Drift migration if the schema has changed from existing.
Implement all three repository impls.
Write unit tests for FieldDiff.computeDiff covering:
  both null, one null, same value, a wins, b wins, annotation format.
Run flutter test && flutter analyze. Fix all failures before stopping.
```

### Phase 2 session
```
Read CLAUDE.md fully before starting.
Implement Phase 2: fix critical bugs listed in section 11.
Rebuild PropertyCard with 3 states per section 6.1.
Use property.displayTitle — never access property.id in UI.
Null-check all financial fields — show "not entered" for null.
Add ExtractionConfidence gate to card financial rendering.
Use AppColors, AppTypography, AppSpacing throughout — no hardcoded values.
Run flutter analyze. Fix all errors before stopping.
```

### Phase 3–8 sessions
```
Read CLAUDE.md fully before starting.
Implement Phase [N]: [name from section 12].
Follow all gesture conventions from section 7.
Follow all animation conventions from section 8.
Follow all coding rules from section 9.
Use only design system tokens — no hardcoded values.
Keep existing BLoC interfaces unchanged unless explicitly updating them.
Run flutter analyze at the end. Fix all errors before stopping.
Commit with message from section 12.
```

---

## 14. Utility Implementations

### PhoneExtractor

```dart
// lib/core/utils/phone_extractor.dart
class PhoneExtractor {
  static final _patterns = [
    RegExp(r'(?:\+91|91)?[6-9]\d{9}'),        // Indian mobile
    RegExp(r'(?:\+91|91)?0?[2-9]\d{9}'),       // Indian landline
    RegExp(r'\b\d{5}\s?\d{5}\b'),              // spaced format
    RegExp(r'\b\d{3}[-.\s]\d{3}[-.\s]\d{4}\b'), // international
  ];

  static List<String> extract(String rawText) {
    final found = <String>{};
    for (final pattern in _patterns) {
      for (final match in pattern.allMatches(rawText)) {
        final cleaned = match.group(0)!.replaceAll(RegExp(r'[\s\-.]'), '');
        if (cleaned.length >= 10) found.add(cleaned);
      }
    }
    return found.toList();
  }
}
```

### AddressResolver

```dart
// lib/core/utils/address_resolver.dart
// Uses geocoding package. Returns (resolvedAddress, neighborhood).
// If geocoding fails, neighborhood is extracted from raw OCR text
// by looking for known area keywords.
// NEVER return null for both — always fall back to 'Unknown area'.
class AddressResolver {
  Future<({String? address, String? neighborhood})> resolve(
    double lat,
    double lng,
  ) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isEmpty) return (address: null, neighborhood: null);
      final p = placemarks.first;
      final address = [p.street, p.subLocality, p.locality, p.postalCode]
          .where((s) => s != null && s.isNotEmpty)
          .join(', ');
      return (address: address, neighborhood: p.subLocality ?? p.locality);
    } catch (_) {
      return (address: null, neighborhood: null);
    }
  }
}
```

---

## 15. GoRouter Configuration

```dart
// lib/app/router.dart
// Routes:
//   /               → BoardScreen
//   /capture        → CaptureScreen
//   /property/:id   → opens PropertyDetailSheet over board (not a new screen)
//   /broker         → BrokerListScreen
//   /compare        → ComparisonScreen (receives propertyAId, propertyBId as extras)
//   /splash         → SplashScreen

// All transitions use CustomTransitionPage with AppAnimations.fadeSlideIn
// PropertyDetailSheet is NOT a route — opened imperatively via showModalBottomSheet
// CompareBar "Compare →" button uses context.push('/compare', extra: {ids})
```

---

> End of CLAUDE.md
> This document is the single source of truth.
> Any deviation from the patterns here must be discussed first.