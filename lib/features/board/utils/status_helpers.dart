import 'package:flutter/material.dart';
import '../../../core/enums/kanban_status.dart';

Color getStatusColor(KanbanStatus status, BuildContext context) {
  switch (status) {
    case KanbanStatus.lead:
      return const Color(0xFF6366F1); // Indigo
    case KanbanStatus.contacted:
      return const Color(0xFFF59E0B); // Amber
    case KanbanStatus.visited:
      return const Color(0xFF8B5CF6); // Purple
    case KanbanStatus.shortlisted:
      return const Color(0xFF10B981); // Emerald
    case KanbanStatus.rejected:
      return const Color(0xFFEF4444); // Red
    case KanbanStatus.followUp:
      return const Color(0xFF3B82F6); // Blue
  }
}

String getStatusLabel(KanbanStatus status) {
  switch (status) {
    case KanbanStatus.lead:
      return 'Lead';
    case KanbanStatus.contacted:
      return 'Contacted';
    case KanbanStatus.visited:
      return 'Visited';
    case KanbanStatus.shortlisted:
      return 'Shortlisted';
    case KanbanStatus.rejected:
      return 'Rejected';
    case KanbanStatus.followUp:
      return 'Follow Up';
  }
}
