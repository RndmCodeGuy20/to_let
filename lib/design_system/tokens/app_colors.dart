import 'package:flutter/material.dart';
import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/enums/property_source.dart';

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
