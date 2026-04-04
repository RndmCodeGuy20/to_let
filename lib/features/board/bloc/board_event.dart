import 'package:equatable/equatable.dart';
import '../../../core/entities/property.dart';
import '../../../core/enums/kanban_status.dart';

abstract class BoardEvent extends Equatable {
  const BoardEvent();

  @override
  List<Object?> get props => [];
}

class BoardStarted extends BoardEvent {
  const BoardStarted();
}

class BoardRefreshed extends BoardEvent {
  const BoardRefreshed();
}

class PropertyMoved extends BoardEvent {
  final String propertyId;
  final KanbanStatus newStatus;

  const PropertyMoved(this.propertyId, this.newStatus);

  @override
  List<Object?> get props => [propertyId, newStatus];
}

class PropertyCreated extends BoardEvent {
  final Property property;

  const PropertyCreated(this.property);

  @override
  List<Object?> get props => [property];
}

class PropertyUpdated extends BoardEvent {
  final Property property;

  const PropertyUpdated(this.property);

  @override
  List<Object?> get props => [property];
}

class PropertyDeleted extends BoardEvent {
  final String propertyId;

  const PropertyDeleted(this.propertyId);

  @override
  List<Object?> get props => [propertyId];
}

class MessageCleared extends BoardEvent {
  const MessageCleared();
}
