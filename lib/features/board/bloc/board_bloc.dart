import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/entities/property.dart';
import '../../../core/enums/kanban_status.dart';
import '../../../core/errors/failures.dart';
import '../../../core/repositories/property_repository.dart';
import '../../../core/utils/app_logger.dart';
import 'board_event.dart';
import 'board_state.dart';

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
    on<_PropertiesUpdated>(_onPropertiesUpdated);
    on<_PropertiesError>(_onPropertiesError);
  }

  Future<void> _onStarted(BoardStarted event, Emitter<BoardState> emit) async {
    AppLogger.info('[BoardBloc] BoardStarted event received');
    await _propertiesSubscription?.cancel();
    emit(state.toLoading());

    try {
      _propertiesSubscription = _repository.watchAll().listen(
        (result) {
          result.when(
            success: (properties) {
              final grouped = <KanbanStatus, List<Property>>{
                for (var status in KanbanStatus.values)
                  status: properties.where((p) => p.status == status).toList(),
              };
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
          add(_PropertiesError(
              UnexpectedFailure('Stream error: $error', stackTrace)));
        },
      );
    } catch (e, st) {
      AppLogger.error('[BoardBloc] Failed to start watching properties', e, st);
      emit(state.toError(
          UnexpectedFailure('Failed to start watching properties: $e', st)));
    }
  }

  Future<void> _onRefreshed(
      BoardRefreshed event, Emitter<BoardState> emit) async {
    try {
      final result = await _repository.getAll();
      result.when(
        success: (properties) {
          final grouped = <KanbanStatus, List<Property>>{
            for (var status in KanbanStatus.values)
              status: properties.where((p) => p.status == status).toList(),
          };
          emit(state.toSuccess(
              columns: grouped, successMessage: 'Properties refreshed'));
        },
        failure: (failure) => emit(state.toError(failure)),
      );
    } catch (e, st) {
      emit(state.toError(
          UnexpectedFailure('Failed to refresh properties: $e', st)));
    }
  }

  Future<void> _onPropertyMoved(
      PropertyMoved event, Emitter<BoardState> emit) async {
    try {
      final result =
          await _repository.updateStatus(event.propertyId, event.newStatus);
      result.when(
        success: (_) {},
        failure: (failure) => emit(state.toError(failure)),
      );
    } catch (e, st) {
      emit(state.toError(UnexpectedFailure('Failed to move property: $e', st)));
    }
  }

  Future<void> _onPropertyCreated(
      PropertyCreated event, Emitter<BoardState> emit) async {
    try {
      final result = await _repository.create(event.property);
      result.when(
        success: (_) {},
        failure: (failure) => emit(state.toError(failure)),
      );
    } catch (e, st) {
      emit(state
          .toError(UnexpectedFailure('Failed to create property: $e', st)));
    }
  }

  Future<void> _onPropertyUpdated(
      PropertyUpdated event, Emitter<BoardState> emit) async {
    try {
      final result = await _repository.update(event.property);
      result.when(
        success: (_) {},
        failure: (failure) => emit(state.toError(failure)),
      );
    } catch (e, st) {
      emit(state
          .toError(UnexpectedFailure('Failed to update property: $e', st)));
    }
  }

  Future<void> _onPropertyDeleted(
      PropertyDeleted event, Emitter<BoardState> emit) async {
    try {
      final result = await _repository.delete(event.propertyId);
      result.when(
        success: (_) {},
        failure: (failure) => emit(state.toError(failure)),
      );
    } catch (e, st) {
      emit(state
          .toError(UnexpectedFailure('Failed to delete property: $e', st)));
    }
  }

  void _onMessageCleared(MessageCleared event, Emitter<BoardState> emit) {
    emit(state.clearMessages());
  }

  void _onPropertiesUpdated(
      _PropertiesUpdated event, Emitter<BoardState> emit) {
    emit(state.toSuccess(columns: event.columns));
  }

  void _onPropertiesError(_PropertiesError event, Emitter<BoardState> emit) {
    emit(state.toError(event.failure));
  }

  @override
  Future<void> close() {
    _propertiesSubscription?.cancel();
    return super.close();
  }
}

class _PropertiesUpdated extends BoardEvent {
  final Map<KanbanStatus, List<Property>> columns;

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
