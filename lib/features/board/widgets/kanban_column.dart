import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../design_system/material/theme_context.dart';
import '../../../core/entities/property.dart';
import '../../../core/enums/property_status.dart';
import '../bloc/board_bloc.dart';
import '../bloc/board_event.dart';
import '../utils/status_helpers.dart';
import 'property_card.dart';

/// A single column in the kanban board representing a property status
class KanbanColumn extends StatefulWidget {
  final PropertyStatus status;
  final List<Property> properties;

  const KanbanColumn({
    super.key,
    required this.status,
    required this.properties,
  });

  @override
  State<KanbanColumn> createState() => _KanbanColumnState();
}

class _KanbanColumnState extends State<KanbanColumn> {
  bool _isDragOver = false;

  @override
  Widget build(BuildContext context) {
    final color = getStatusColor(widget.status, context);

    return DragTarget<Property>(
      onWillAcceptWithDetails: (details) {
        setState(() => _isDragOver = true);
        return details.data.status != widget.status;
      },
      onLeave: (_) {
        setState(() => _isDragOver = false);
      },
      onAcceptWithDetails: (details) {
        setState(() => _isDragOver = false);
        context.read<BoardBloc>().add(
          PropertyMoved(details.data.id, widget.status),
        );
      },
      builder: (context, candidateData, rejectedData) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 320,
          margin: const EdgeInsets.only(right: 16),
          decoration: BoxDecoration(
            color: _isDragOver
                ? color.withOpacity(0.05)
                : context.tokens.surface.base,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isDragOver ? color : context.tokens.border.subtle,
              width: _isDragOver ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: context.tokens.surface.inverse.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildColumnHeader(color),
              Expanded(child: _buildPropertiesList()),
            ],
          ),
        );
      },
    );
  }

  Widget _buildColumnHeader(Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // color: color.withOpacity(0.08),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              getStatusLabel(widget.status).toUpperCase(),
              style: TextStyle(
                fontFamily: 'gilroy',
                fontWeight: FontWeight.w600,
                color: context.tokens.text.secondary,
                fontSize: 13,
                letterSpacing: 0.5,
              ),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            // padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            height: 24,
            width: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${widget.properties.length}',
              style: TextStyle(
                fontFamily: 'gilroy',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPropertiesList() {
    if (widget.properties.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'No properties',
            style: TextStyle(color: context.tokens.text.tertiary, fontSize: 14),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: widget.properties.length,
      itemBuilder: (context, index) {
        final property = widget.properties[index];
        return PropertyCard(
          property: property,
          color: getStatusColor(widget.status, context),
        );
      },
    );
  }
}
