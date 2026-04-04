import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/models/property_model.dart';

/// Data source interface for property persistence.
/// Works with [PropertyModel] (not the domain entity).
abstract class PropertyDataSource {
  Stream<List<PropertyModel>> watchAll();
  Stream<List<PropertyModel>> watchByStatus(KanbanStatus status);
  Future<List<PropertyModel>> getAll();
  Future<PropertyModel?> getById(String id);
  Future<void> create(PropertyModel model);
  Future<void> update(PropertyModel model);
  Future<void> updateStatus(String id, KanbanStatus status);
  Future<void> delete(String id);
  Future<void> clear();
  Future<void> dispose();
}
