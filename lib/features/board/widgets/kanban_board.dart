import 'package:flutter/material.dart';
import '../../../core/enums/property_status.dart';
import '../bloc/board_state.dart';
import 'kanban_column.dart';

/// Main board widget displaying all property columns
class KanbanBoard extends StatelessWidget {
  final BoardState state;

  const KanbanBoard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: 16, // Space for floating bottom bar
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: PropertyStatus.values.map((status) {
          final properties = state.columns[status] ?? [];
          return KanbanColumn(status: status, properties: properties);
        }).toList(),
      ),
    );
  }
}
