import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/entities/property.dart';
import '../../../core/enums/property_status.dart';
import '../../../core/errors/failures.dart';
import '../../../core/repositories/property_repository.dart';
import '../../../core/utils/app_logger.dart';
import 'board_event.dart';
import 'board_state.dart';

/// BLoC for managing the property board (Kanban)
class BoardBloc extends Bloc<BoardEvent, BoardState> {
  final PropertyRepository _repository;
  StreamSubscription? _propertiesSubscription;

  BoardBloc({required PropertyRepository repository})
    : _repository = repository,
      super(BoardState.initial()) {
    on<BoardStarted>(_onStarted);
    on<BoardRefreshed>(_onRefreshed);
    on<PropertyMoved>(_onPropertyMoved);
    on<PropertyCreated>(_onPropertyCreated);
    on<PropertyUpdated>(_onPropertyUpdated);
    on<PropertyDeleted>(_onPropertyDeleted);
    on<MessageCleared>(_onMessageCleared);
    // Internal events
    on<_PropertiesUpdated>(_onPropertiesUpdated);
    on<_PropertiesError>(_onPropertiesError);
  }

  /// Handle BoardStarted event - Start watching properties
  Future<void> _onStarted(BoardStarted event, Emitter<BoardState> emit) async {
    AppLogger.info('[BoardBloc] BoardStarted event received');

    await _propertiesSubscription?.cancel();

    emit(state.toLoading());

    try {
      AppLogger.debug('[BoardBloc] Setting up properties stream subscription');

      _propertiesSubscription = _repository.watchAll().listen(
        (result) {
          AppLogger.debug('[BoardBloc] Received result from stream');

          result.when(
            success: (properties) {
              AppLogger.info(
                '[BoardBloc] Stream success: ${properties.length} properties',
              );

              // Group properties by status
              final grouped = <PropertyStatus, List<Property>>{
                for (var status in PropertyStatus.values)
                  status: properties.where((p) => p.status == status).toList(),
              };

              AppLogger.debug(
                '[BoardBloc] Grouped properties: ${grouped.map((k, v) => MapEntry(k.name, v.length))}',
              );

              add(_PropertiesUpdated(grouped));
            },
            failure: (failure) {
              AppLogger.error('[BoardBloc] Stream failure: ${failure.message}');
              add(_PropertiesError(failure));
            },
          );
        },
        onError: (error, stackTrace) {
          AppLogger.error('[BoardBloc] Stream error', error, stackTrace);
          add(
            _PropertiesError(
              UnexpectedFailure('Stream error: $error', stackTrace),
            ),
          );
        },
      );
    } catch (e, st) {
      AppLogger.error('[BoardBloc] Failed to start watching properties', e, st);
      emit(
        state.toError(
          UnexpectedFailure('Failed to start watching properties: $e', st),
        ),
      );
    }
  }

  /// Handle BoardRefreshed event - Refresh properties
  Future<void> _onRefreshed(
    BoardRefreshed event,
    Emitter<BoardState> emit,
  ) async {
    AppLogger.info('[BoardBloc] BoardRefreshed event received');

    try {
      final result = await _repository.getAll();

      result.when(
        success: (properties) {
          AppLogger.info(
            '[BoardBloc] Refresh success: ${properties.length} properties',
          );

          final grouped = <PropertyStatus, List<Property>>{
            for (var status in PropertyStatus.values)
              status: properties.where((p) => p.status == status).toList(),
          };

          emit(
            state.toSuccess(
              columns: grouped,
              successMessage: 'Properties refreshed',
            ),
          );
        },
        failure: (failure) {
          AppLogger.error('[BoardBloc] Refresh failure: ${failure.message}');
          emit(state.toError(failure));
        },
      );
    } catch (e, st) {
      AppLogger.error('[BoardBloc] Refresh error', e, st);
      emit(
        state.toError(
          UnexpectedFailure('Failed to refresh properties: $e', st),
        ),
      );
    }
  }

  /// Handle PropertyMoved event - Move property to new status
  Future<void> _onPropertyMoved(
    PropertyMoved event,
    Emitter<BoardState> emit,
  ) async {
    AppLogger.info(
      '[BoardBloc] PropertyMoved: ${event.propertyId} -> ${event.newStatus.name}',
    );

    try {
      final result = await _repository.updateStatus(
        event.propertyId,
        event.newStatus,
      );

      result.when(
        success: (property) {
          AppLogger.info(
            '[BoardBloc] Property moved successfully: ${property.id}',
          );
          // No need to emit here - the stream will update automatically
        },
        failure: (failure) {
          AppLogger.error(
            '[BoardBloc] Failed to move property: ${failure.message}',
          );
          emit(state.toError(failure));
        },
      );
    } catch (e, st) {
      AppLogger.error('[BoardBloc] Error moving property', e, st);
      emit(state.toError(UnexpectedFailure('Failed to move property: $e', st)));
    }
  }

  /// Handle PropertyCreated event
  Future<void> _onPropertyCreated(
    PropertyCreated event,
    Emitter<BoardState> emit,
  ) async {
    AppLogger.info('[BoardBloc] PropertyCreated: ${event.property.id}');

    try {
      final result = await _repository.create(event.property);

      result.when(
        success: (property) {
          AppLogger.info(
            '[BoardBloc] Property created successfully: ${property.id}',
          );
          // Stream will update automatically
        },
        failure: (failure) {
          AppLogger.error(
            '[BoardBloc] Failed to create property: ${failure.message}',
          );
          emit(state.toError(failure));
        },
      );
    } catch (e, st) {
      AppLogger.error('[BoardBloc] Error creating property', e, st);
      emit(
        state.toError(UnexpectedFailure('Failed to create property: $e', st)),
      );
    }
  }

  /// Handle PropertyUpdated event
  Future<void> _onPropertyUpdated(
    PropertyUpdated event,
    Emitter<BoardState> emit,
  ) async {
    AppLogger.info('[BoardBloc] PropertyUpdated: ${event.property.id}');

    try {
      final result = await _repository.update(event.property);

      result.when(
        success: (property) {
          AppLogger.info(
            '[BoardBloc] Property updated successfully: ${property.id}',
          );
          // Stream will update automatically
        },
        failure: (failure) {
          AppLogger.error(
            '[BoardBloc] Failed to update property: ${failure.message}',
          );
          emit(state.toError(failure));
        },
      );
    } catch (e, st) {
      AppLogger.error('[BoardBloc] Error updating property', e, st);
      emit(
        state.toError(UnexpectedFailure('Failed to update property: $e', st)),
      );
    }
  }

  /// Handle PropertyDeleted event
  Future<void> _onPropertyDeleted(
    PropertyDeleted event,
    Emitter<BoardState> emit,
  ) async {
    AppLogger.info('[BoardBloc] PropertyDeleted: ${event.propertyId}');

    try {
      final result = await _repository.delete(event.propertyId);

      result.when(
        success: (_) {
          AppLogger.info('[BoardBloc] Property deleted successfully');
          // Stream will update automatically
        },
        failure: (failure) {
          AppLogger.error(
            '[BoardBloc] Failed to delete property: ${failure.message}',
          );
          emit(state.toError(failure));
        },
      );
    } catch (e, st) {
      AppLogger.error('[BoardBloc] Error deleting property', e, st);
      emit(
        state.toError(UnexpectedFailure('Failed to delete property: $e', st)),
      );
    }
  }

  /// Handle MessageCleared event
  void _onMessageCleared(MessageCleared event, Emitter<BoardState> emit) {
    emit(state.clearMessages());
  }

  /// Internal event handlers

  void _onPropertiesUpdated(
    _PropertiesUpdated event,
    Emitter<BoardState> emit,
  ) {
    emit(state.toSuccess(columns: event.columns));
  }

  void _onPropertiesError(_PropertiesError event, Emitter<BoardState> emit) {
    emit(state.toError(event.failure));
  }

  @override
  Future<void> close() {
    AppLogger.info('[BoardBloc] Closing and cancelling subscriptions');
    _propertiesSubscription?.cancel();
    return super.close();
  }
}

/// Internal events (not exposed to UI)
class _PropertiesUpdated extends BoardEvent {
  final Map<PropertyStatus, List<Property>> columns;

  const _PropertiesUpdated(this.columns);

  @override
  List<Object?> get props => [columns];
}

class _PropertiesError extends BoardEvent {
  final Failure failure;

  const _PropertiesError(this.failure);

  @override
  List<Object?> get props => [failure];
}
