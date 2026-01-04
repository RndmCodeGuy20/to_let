import 'dart:async';
import '../../models/property_model.dart';
import '../../enums/property_status.dart';
import '../../utils/app_logger.dart';
import '../property_data_source.dart';

/// In-memory implementation of PropertyDataSource for development/testing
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
        createdAt: now.subtract(const Duration(days: 5)),
        status: PropertyStatus.lead,
        title: '2 BHK in Koramangala',
        address: 'Koramangala 4th Block, Bangalore',
        ownerName: 'Rajesh Kumar',
        ownerPhone: '+91 98765 43210',
        rent: 25000.0,
        notes: 'Near forum mall, good connectivity',
      ),
      PropertyModel(
        id: '2',
        createdAt: now.subtract(const Duration(days: 3)),
        status: PropertyStatus.called,
        title: '3 BHK in Indiranagar',
        address: 'Indiranagar 12th Main, Bangalore',
        ownerName: 'Priya Sharma',
        ownerPhone: '+91 98765 43211',
        rent: 35000.0,
        notes: 'Spacious, well maintained',
      ),
      PropertyModel(
        id: '3',
        createdAt: now.subtract(const Duration(days: 2)),
        status: PropertyStatus.followUp,
        title: '1 BHK in HSR Layout',
        address: 'HSR Layout Sector 2, Bangalore',
        ownerName: 'Amit Patel',
        ownerPhone: '+91 98765 43212',
        rent: 18000.0,
        notes: 'Bachelor friendly',
      ),
      PropertyModel(
        id: '4',
        createdAt: now.subtract(const Duration(days: 1)),
        status: PropertyStatus.shortlisted,
        title: '2 BHK in Whitefield',
        address: 'Whitefield Main Road, Bangalore',
        ownerName: 'Suresh Reddy',
        ownerPhone: '+91 98765 43213',
        rent: 22000.0,
        notes: 'Near IT parks, parking available',
      ),
    ]);
    // Don't emit here - wait for subscription
  }

  void _emitUpdate() {
    if (!_isDisposed) {
      final snapshot = List<PropertyModel>.from(_storage);
      AppLogger.debug('Emitting ${snapshot.length} properties to stream');
      _controller.add(snapshot);
    }
  }

  @override
  Stream<List<PropertyModel>> watchAll() {
    AppLogger.info('watchAll() called - creating stream with initial data');

    // Return a stream that immediately emits current data, then listens to updates
    return Stream<List<PropertyModel>>.multi((controller) {
      // Emit initial data immediately
      final initialData = List<PropertyModel>.from(_storage);
      AppLogger.info('Emitting initial data: ${initialData.length} properties');
      controller.add(initialData);

      // Then listen to future updates
      final subscription = _controller.stream.listen((data) {
        AppLogger.debug('Forwarding update: ${data.length} properties');
        controller.add(data);
      }, onError: controller.addError);

      controller.onCancel = () {
        AppLogger.debug('Stream cancelled');
        subscription.cancel();
      };
    });
  }

  @override
  Future<List<PropertyModel>> getAll() async {
    AppLogger.info('getAll() called, returning ${_storage.length} properties');
    return List.from(_storage);
  }

  @override
  Future<PropertyModel?> getById(String id) async {
    AppLogger.info('getById() called for id: $id');
    try {
      return _storage.firstWhere((p) => p.id == id);
    } catch (e) {
      AppLogger.warning('Property not found with id: $id');
      return null;
    }
  }

  @override
  Future<PropertyModel> create(PropertyModel property) async {
    AppLogger.info('create() called for property: ${property.id}');

    // Check for duplicate ID
    if (_storage.any((p) => p.id == property.id)) {
      throw Exception('Property with id ${property.id} already exists');
    }

    _storage.add(property);
    _emitUpdate();

    AppLogger.info('Property created successfully: ${property.id}');
    return property;
  }

  @override
  Future<PropertyModel> update(PropertyModel property) async {
    AppLogger.info('update() called for property: ${property.id}');

    final index = _storage.indexWhere((p) => p.id == property.id);
    if (index == -1) {
      throw Exception('Property not found: ${property.id}');
    }

    final updated = property.copyWith(updatedAt: DateTime.now());
    _storage[index] = updated;
    _emitUpdate();

    AppLogger.info('Property updated successfully: ${property.id}');
    return updated;
  }

  @override
  Future<PropertyModel> updateStatus(String id, PropertyStatus status) async {
    AppLogger.info('updateStatus() called for id: $id, newStatus: $status');

    final index = _storage.indexWhere((p) => p.id == id);
    if (index == -1) {
      throw Exception('Property not found: $id');
    }

    final updated = _storage[index].copyWith(
      status: status,
      updatedAt: DateTime.now(),
    );
    _storage[index] = updated;
    _emitUpdate();

    AppLogger.info('Property status updated: $id -> ${status.name}');
    return updated;
  }

  @override
  Future<void> delete(String id) async {
    AppLogger.info('delete() called for id: $id');

    final initialLength = _storage.length;
    _storage.removeWhere((p) => p.id == id);

    if (_storage.length == initialLength) {
      throw Exception('Property not found: $id');
    }

    _emitUpdate();
    AppLogger.info('Property deleted: $id');
  }

  @override
  Future<void> clear() async {
    AppLogger.info('clear() called');
    _storage.clear();
    _emitUpdate();
  }

  void dispose() {
    AppLogger.info('Disposing InMemoryPropertyDataSource');
    _isDisposed = true;
    _controller.close();
  }
}
