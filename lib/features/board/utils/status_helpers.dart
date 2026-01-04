import 'package:flutter/material.dart';
import '../../../design_system/app_theme.dart';
import '../../../core/enums/property_status.dart';

/// Get the color associated with a property status
Color getStatusColor(PropertyStatus status, BuildContext context) {
  switch (status) {
    case PropertyStatus.lead:
      return DesignSystem.primary.shade500;
    case PropertyStatus.called:
      return DesignSystem.warning.shade500;
    case PropertyStatus.followUp:
      return const Color(0xFF8B5CF6); // Purple
    case PropertyStatus.shortlisted:
      return DesignSystem.success.shade500;
    case PropertyStatus.dropped:
      return DesignSystem.error.shade500;
  }
}

/// Get the display label for a property status
String getStatusLabel(PropertyStatus status) {
  switch (status) {
    case PropertyStatus.lead:
      return 'Lead';
    case PropertyStatus.called:
      return 'Called';
    case PropertyStatus.followUp:
      return 'Follow Up';
    case PropertyStatus.shortlisted:
      return 'Shortlisted';
    case PropertyStatus.dropped:
      return 'Dropped';
  }
}
