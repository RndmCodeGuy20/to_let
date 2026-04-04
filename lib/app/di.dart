import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../core/database/app_database.dart';
import '../core/datasources/broker_data_source.dart';
import '../core/datasources/comparison_data_source.dart';
import '../core/datasources/property_data_source.dart';
import '../core/datasources/impl/drift_broker_data_source.dart';
import '../core/datasources/impl/drift_comparison_data_source.dart';
import '../core/datasources/impl/drift_property_data_source.dart';
import '../core/datasources/impl/in_memory_property_data_source.dart';
import '../core/repositories/broker_repository.dart';
import '../core/repositories/comparison_repository.dart';
import '../core/repositories/property_repository.dart';
import '../core/repositories/impl/broker_repository_impl.dart';
import '../core/repositories/impl/comparison_repository_impl.dart';
import '../core/repositories/impl/property_repository_impl.dart';
import '../features/capture/di/capture_di.dart';

final GetIt sl = GetIt.instance;

Future<void> initDi({bool isTesting = false}) async {
  final http.Client httpClient = http.Client();
  sl.registerSingleton<http.Client>(httpClient);

  // Database
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // Data sources
  if (isTesting) {
    sl.registerLazySingleton<PropertyDataSource>(
      () => InMemoryPropertyDataSource(),
    );
  } else {
    sl.registerLazySingleton<PropertyDataSource>(
      () => DriftPropertyDataSource(database: sl<AppDatabase>()),
    );
  }

  sl.registerLazySingleton<BrokerDataSource>(
    () => DriftBrokerDataSource(database: sl<AppDatabase>()),
  );

  sl.registerLazySingleton<ComparisonDataSource>(
    () => DriftComparisonDataSource(database: sl<AppDatabase>()),
  );

  // Repositories
  sl.registerLazySingleton<PropertyRepository>(
    () => PropertyRepositoryImpl(dataSource: sl<PropertyDataSource>()),
  );

  sl.registerLazySingleton<BrokerRepository>(
    () => BrokerRepositoryImpl(dataSource: sl<BrokerDataSource>()),
  );

  sl.registerLazySingleton<ComparisonRepository>(
    () => ComparisonRepositoryImpl(dataSource: sl<ComparisonDataSource>()),
  );

  // Features
  initCaptureFeature(sl);
}

Future<void> resetDi() async {
  await sl.reset();
}
