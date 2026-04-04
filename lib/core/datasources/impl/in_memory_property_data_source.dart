import 'dart:async';
import 'package:to_let/core/enums/kanban_status.dart';
import 'package:to_let/core/enums/property_source.dart';
import 'package:to_let/core/enums/property_type.dart';
import 'package:to_let/core/models/property_model.dart';
import 'package:to_let/core/utils/app_logger.dart';
import '../property_data_source.dart';

/// In-memory implementation of PropertyDataSource for development/testing.
class InMemoryPropertyDataSource implements PropertyDataSource {
  final _controller = StreamController<List<PropertyModel>>.broadcast(
    sync: true,
  );
  final List<PropertyModel> _storage = [];
  bool _isDisposed = false;

  InMemoryPropertyDataSource() {
    _initializeMockData();
    AppLogger.info(
      'InMemoryPropertyDataSource initialized with ${_storage.length} properties',
    );
  }

  void _initializeMockData() {
    final now = DateTime.now();
    _storage.addAll([
      PropertyModel(
        id: '1',
        capturedAt: now.subtract(const Duration(days: 5)),
        status: KanbanStatus.lead,
        neighborhood: 'Koramangala',
        resolvedAddress: 'Koramangala 4th Block, Bangalore',
        latitude: 12.9352,
        longitude: 77.6245,
        type: PropertyType.bhk2,
        source: PropertySource.owner,
        ownerName: 'Rajesh Kumar',
        ownerPhone: '+91 98765 43210',
        rentMonthly: 25000,
        notes: 'Near forum mall, good connectivity',
      ),
      PropertyModel(
        id: '2',
        capturedAt: now.subtract(const Duration(days: 3)),
        status: KanbanStatus.contacted,
        neighborhood: 'Indiranagar',
        resolvedAddress: 'Indiranagar 12th Main, Bangalore',
        latitude: 12.9784,
        longitude: 77.6408,
        type: PropertyType.bhk3,
        source: PropertySource.broker,
        ownerName: 'Priya Sharma',
        ownerPhone: '+91 98765 43211',
        rentMonthly: 35000,
        notes: 'Spacious, well maintained',
      ),
      PropertyModel(
        id: '3',
        capturedAt: now.subtract(const Duration(days: 2)),
        status: KanbanStatus.followUp,
        neighborhood: 'HSR Layout',
        resolvedAddress: 'HSR Layout Sector 2, Bangalore',
        latitude: 12.9082,
        longitude: 77.6476,
        type: PropertyType.bhk1,
        source: PropertySource.owner,
        ownerName: 'Amit Patel',
        ownerPhone: '+91 98765 43212',
        rentMonthly: 18000,
        notes: 'Bachelor friendly',
      ),
      PropertyModel(
        id: '4',
        capturedAt: now.subtract(const Duration(days: 1)),
        status: KanbanStatus.shortlisted,
        neighborhood: 'Whitefield',
        resolvedAddress: 'Whitefield Main Road, Bangalore',
        latitude: 12.9698,
        longitude: 77.7499,
        type: PropertyType.bhk2,
        source: PropertySource.broker,
        ownerName: 'Suresh Reddy',
        ownerPhone: '+91 98765 43213',
        rentMonthly: 22000,
        notes: 'Near IT parks, parking available',
      ),
    ]);
  }

  void _emitUpdate() {
    if (!_isDisposed) {
      _controller.add(List<PropertyModel>.from(_storage));
    }
  }

  @override
  Stream<List<PropertyModel>> watchAll() {
    return Stream<List<PropertyModel>>.multi((controller) {
      controller.add(List<PropertyModel>.from(_storage));

      final subscription = _controller.stream.listen(
        controller.add,
        onError: controller.addError,
      );

      controller.onCancel = () => subscription.cancel();
    });
  }

  @override
  Stream<List<PropertyModel>> watchByStatus(KanbanStatus status) {
    return watchAll().map(
      (list) => list.where((p) => p.status == status).toList(),
    );
  }

  @override
  Future<List<PropertyModel>> getAll() async {
    return List.from(_storage);
  }

  @override
  Future<PropertyModel?> getById(String id) async {
    try {
      return _storage.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> create(PropertyModel model) async {
    if (_storage.any((p) => p.id == model.id)) {
      throw Exception('Property with id ${model.id} already exists');
    }
    _storage.add(model);
    _emitUpdate();
  }

  @override
  Future<void> update(PropertyModel model) async {
    final index = _storage.indexWhere((p) => p.id == model.id);
    if (index == -1) throw Exception('Property not found: ${model.id}');
    _storage[index] = model;
    _emitUpdate();
  }

  @override
  Future<void> updateStatus(String id, KanbanStatus status) async {
    final index = _storage.indexWhere((p) => p.id == id);
    if (index == -1) throw Exception('Property not found: $id');

    final old = _storage[index];
    _storage[index] = PropertyModel(
      id: old.id,
      brokerId: old.brokerId,
      latitude: old.latitude,
      longitude: old.longitude,
      resolvedAddress: old.resolvedAddress,
      neighborhood: old.neighborhood,
      type: old.type,
      source: old.source,
      photoUris: old.photoUris,
      ownerName: old.ownerName,
      ownerPhone: old.ownerPhone,
      rentMonthly: old.rentMonthly,
      deposit: old.deposit,
      maintenance: old.maintenance,
      miscellaneous: old.miscellaneous,
      hasParking: old.hasParking,
      hasPowerBackup: old.hasPowerBackup,
      hasCctv: old.hasCctv,
      isPetFriendly: old.isPetFriendly,
      facing: old.facing,
      furnishing: old.furnishing,
      balconies: old.balconies,
      status: status,
      floorNumber: old.floorNumber,
      addressResolved: old.addressResolved,
      phoneExtracted: old.phoneExtracted,
      rentExtracted: old.rentExtracted,
      capturedAt: old.capturedAt,
      lastContactedAt: old.lastContactedAt,
      notes: old.notes,
      distanceKm: old.distanceKm,
    );
    _emitUpdate();
  }

  @override
  Future<void> delete(String id) async {
    final initialLength = _storage.length;
    _storage.removeWhere((p) => p.id == id);
    if (_storage.length == initialLength) {
      throw Exception('Property not found: $id');
    }
    _emitUpdate();
  }

  @override
  Future<void> clear() async {
    _storage.clear();
    _emitUpdate();
  }

  @override
  Future<void> dispose() async {
    AppLogger.info('Disposing InMemoryPropertyDataSource');
    _isDisposed = true;
    await _controller.close();
  }
}
