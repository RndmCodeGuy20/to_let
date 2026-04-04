import 'package:to_let/core/entities/broker.dart';

abstract class BrokerDataSource {
  Stream<List<Broker>> watchAll();
  Future<List<Broker>> getAll();
  Future<Broker?> getById(String id);
  Future<void> create(Broker broker);
  Future<void> update(Broker broker);
  Future<void> delete(String id);
}
