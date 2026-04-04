import '../entities/property.dart';
import '../enums/kanban_status.dart';
import '../types/result.dart';

abstract class PropertyRepository {
  Stream<Result<List<Property>>> watchAll();
  Stream<Result<List<Property>>> watchByStatus(KanbanStatus status);
  Stream<Result<List<Property>>> watchByBroker(String brokerId);

  Future<Result<Property>> getById(String id);
  Future<Result<List<Property>>> getAll();

  Future<Result<Property>> create(Property property);
  Future<Result<Property>> update(Property property);
  Future<Result<void>> updateStatus(String id, KanbanStatus status);
  Future<Result<void>> delete(String id);
  Future<Result<void>> clear();
}
