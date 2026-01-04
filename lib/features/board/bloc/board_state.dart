import 'package:equatable/equatable.dart';
import '../../../core/entities/property.dart';
import '../../../core/enums/property_status.dart';
import '../../../core/errors/failures.dart';

/// Represents the state of the board
class BoardState extends Equatable {
  final Map<PropertyStatus, List<Property>> columns;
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

  /// Initial state with empty columns and loading true
  factory BoardState.initial() {
    return BoardState(
      columns: {for (var status in PropertyStatus.values) status: []},
      isLoading: true,
      isInitialized: false,
    );
  }

  /// Loading state while fetching data
  BoardState toLoading() {
    return BoardState(
      columns: columns,
      isLoading: true,
      isInitialized: isInitialized,
    );
  }

  /// Success state with loaded data
  BoardState toSuccess({
    required Map<PropertyStatus, List<Property>> columns,
    String? successMessage,
  }) {
    return BoardState(
      columns: columns,
      isLoading: false,
      isInitialized: true,
      successMessage: successMessage,
    );
  }

  /// Error state with failure
  BoardState toError(Failure failure) {
    return BoardState(
      columns: columns,
      isLoading: false,
      isInitialized: isInitialized,
      failure: failure,
    );
  }

  /// Clear any temporary messages
  BoardState clearMessages() {
    return BoardState(
      columns: columns,
      isLoading: isLoading,
      isInitialized: isInitialized,
    );
  }

  /// Check if the board has any properties
  bool get hasProperties => columns.values.any((list) => list.isNotEmpty);

  /// Get total count of properties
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
