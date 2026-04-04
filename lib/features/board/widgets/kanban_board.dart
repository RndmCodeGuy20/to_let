import 'package:flutter/material.dart';
import '../../../core/enums/kanban_status.dart';
import '../bloc/board_state.dart';
import 'kanban_column.dart';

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
        bottom: 16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: KanbanStatus.values.map((status) {
          final properties = state.columns[status] ?? [];
          return KanbanColumn(status: status, properties: properties);
        }).toList(),
      ),
    );
  }
}
