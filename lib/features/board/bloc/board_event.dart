import 'package:equatable/equatable.dart';
import '../../../core/entities/property.dart';
import '../../../core/enums/property_status.dart';

/// Base event for board BLoC
abstract class BoardEvent extends Equatable {
  const BoardEvent();

  @override
  List<Object?> get props => [];
}

/// Event to start watching properties
class BoardStarted extends BoardEvent {
  const BoardStarted();
}

/// Event to refresh properties
class BoardRefreshed extends BoardEvent {
  const BoardRefreshed();
}

/// Event when a property is moved to a different status
class PropertyMoved extends BoardEvent {
  final String propertyId;
  final PropertyStatus newStatus;

  const PropertyMoved(this.propertyId, this.newStatus);

  @override
  List<Object?> get props => [propertyId, newStatus];
}

/// Event to create a new property
class PropertyCreated extends BoardEvent {
  final Property property;

  const PropertyCreated(this.property);

  @override
  List<Object?> get props => [property];
}

/// Event to update a property
class PropertyUpdated extends BoardEvent {
  final Property property;

  const PropertyUpdated(this.property);

  @override
  List<Object?> get props => [property];
}

/// Event to delete a property
class PropertyDeleted extends BoardEvent {
  final String propertyId;

  const PropertyDeleted(this.propertyId);

  @override
  List<Object?> get props => [propertyId];
}

/// Event to clear messages
class MessageCleared extends BoardEvent {
  const MessageCleared();
}
