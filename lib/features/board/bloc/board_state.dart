import 'package:equatable/equatable.dart';
import '../../../core/entities/property.dart';
import '../../../core/enums/kanban_status.dart';
import '../../../core/errors/failures.dart';

class BoardState extends Equatable {
  final Map<KanbanStatus, List<Property>> columns;
  final bool isLoading;
  final bool isInitialized;
  final Failure? failure;
  final String? successMessage;

  const BoardState({
    required this.columns,
    this.isLoading = false,
    this.isInitialized = false,
    this.failure,
    this.successMessage,
  });

  factory BoardState.initial() {
    return BoardState(
      columns: {for (var status in KanbanStatus.values) status: []},
      isLoading: true,
      isInitialized: false,
    );
  }

  BoardState toLoading() {
    return BoardState(
      columns: columns,
      isLoading: true,
      isInitialized: isInitialized,
    );
  }

  BoardState toSuccess({
    required Map<KanbanStatus, List<Property>> columns,
    String? successMessage,
  }) {
    return BoardState(
      columns: columns,
      isLoading: false,
      isInitialized: true,
      successMessage: successMessage,
    );
  }

  BoardState toError(Failure failure) {
    return BoardState(
      columns: columns,
      isLoading: false,
      isInitialized: isInitialized,
      failure: failure,
    );
  }

  BoardState clearMessages() {
    return BoardState(
      columns: columns,
      isLoading: isLoading,
      isInitialized: isInitialized,
    );
  }

  bool get hasProperties => columns.values.any((list) => list.isNotEmpty);
  int get totalCount =>
      columns.values.fold(0, (sum, list) => sum + list.length);

  @override
  List<Object?> get props => [
        columns,
        isLoading,
        isInitialized,
        failure,
        successMessage,
      ];
}
