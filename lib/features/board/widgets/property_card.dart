import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:to_let/design_system/material/theme_context.dart';
import '../../../design_system/app_theme.dart';
import '../../../core/entities/property.dart';
import '../../../core/enums/property_status.dart';
import '../bloc/board_bloc.dart';
import '../bloc/board_event.dart';
import '../utils/status_helpers.dart';
import 'property_detail_view.dart';
import 'property_detail/financial_details_model.dart';

/// A card representing a single property in the kanban board
class PropertyCard extends StatefulWidget {
  final Property property;
  final Color color;

  const PropertyCard({super.key, required this.property, required this.color});

  @override
  State<PropertyCard> createState() => _PropertyCardState();
}

class _PropertyCardState extends State<PropertyCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable<Property>(
      data: widget.property,
      feedback: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 296,
          child: Opacity(
            opacity: 0.9,
            child: _buildCardContent(isDragging: true),
          ),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: _buildCardContent()),
      onDragStarted: () {
        HapticFeedback.mediumImpact();
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: GestureDetector(
          onTapDown: (_) {
            setState(() => _isPressed = true);
            _controller.forward();
          },
          onTapUp: (_) {
            setState(() => _isPressed = false);
            _controller.reverse();
            _navigateToDetail(context);
          },
          onTapCancel: () {
            setState(() => _isPressed = false);
            _controller.reverse();
          },
          child: _buildCardContent(),
        ),
      ),
    );
  }

  Widget _buildCardContent({bool isDragging = false}) {
    // Get rent from financial details JSON
    final financialDetails = FinancialDetails.fromJsonString(
      widget.property.financialDetails,
    );
    final rent = financialDetails?.rent ?? widget.property.rent;

    final cardContent = Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: context.tokens.surface.base,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.tokens.border.subtle, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: isDragging
                ? widget.color.withOpacity(0.3)
                : context.tokens.surface.inverse.withOpacity(0.04),
            blurRadius: isDragging ? 20 : 8,
            offset: Offset(0, isDragging ? 8 : 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.property.title ?? 'Property ${widget.property.id}',
                    style: TextStyle(
                      fontFamily: 'gilroy',
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: context.tokens.text.primary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                if (!isDragging)
                  GestureDetector(
                    onTap: () => _confirmDelete(context),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: DesignSystem.error.shade500.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        Icons.delete_outline,
                        size: 16,
                        color: DesignSystem.error.shade500,
                      ),
                    ),
                  ),
                const SizedBox(width: 4),
                Icon(
                  Icons.drag_indicator,
                  size: 18,
                  color: context.tokens.text.tertiary,
                ),
              ],
            ),
            if (widget.property.address != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    size: 14,
                    color: context.tokens.text.tertiary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      widget.property.address!,
                      style: TextStyle(
                        fontFamily: 'gilroy',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: context.tokens.text.secondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
            if (rent != null && rent > 0) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '₹${rent.toStringAsFixed(0)}/month',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: widget.color,
                  ),
                ),
              ),
            ],
            if (widget.property.ownerName != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    Icons.person_outline_rounded,
                    size: 14,
                    color: context.tokens.text.tertiary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    widget.property.ownerName!,
                    style: TextStyle(
                      fontSize: 13,
                      color: context.tokens.text.secondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );

    // Wrap with Hero only if not dragging
    if (isDragging) {
      return cardContent;
    }

    return Hero(
      tag: 'property-${widget.property.id}',
      child: Material(color: Colors.transparent, child: cardContent),
    );
  }

  void _navigateToDetail(BuildContext context) {
    final boardBloc = context.read<BoardBloc>();

    context.push(
      '/property/${widget.property.id}',
      extra: {
        'builder': (BuildContext ctx) => PropertyDetailView(
          property: widget.property,
          statusColor: widget.color,
          onPropertyUpdated: (updatedProperty) {
            boardBloc.add(PropertyUpdated(updatedProperty));
          },
        ),
      },
    );
  }

  void _showPropertyActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: context.tokens.surface.base,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.property.title ??
                            'Property ${widget.property.id}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'ID: ${widget.property.id}',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: widget.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.arrow_forward, color: widget.color),
                  ),
                  title: const Text('Move to...'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.pop(context);
                    _showMoveToDialog(context);
                  },
                ),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.delete, color: Color(0xFFEF4444)),
                  ),
                  title: const Text(
                    'Delete',
                    style: TextStyle(color: Color(0xFFEF4444)),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _confirmDelete(context);
                  },
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showMoveToDialog(BuildContext context) {
    final boardBloc = context.read<BoardBloc>();
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Move to',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: PropertyStatus.values.map((status) {
              if (status == widget.property.status) {
                return const SizedBox.shrink();
              }
              final color = getStatusColor(status, context);
              return InkWell(
                onTap: () {
                  boardBloc.add(PropertyMoved(widget.property.id, status));
                  Navigator.pop(context);
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: color.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        getStatusLabel(status),
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _confirmDelete(BuildContext context) {
    final boardBloc = context.read<BoardBloc>();
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Delete Property',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          content: const Text('Are you sure you want to delete this property?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(color: context.tokens.text.secondary),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                boardBloc.add(PropertyDeleted(widget.property.id));
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: DesignSystem.error.shade500,
                foregroundColor: context.tokens.text.inverse,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
