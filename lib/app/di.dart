import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../core/database/app_database.dart';
import '../core/datasources/property_data_source.dart';
import '../core/datasources/impl/drift_property_data_source.dart';
import '../core/datasources/impl/in_memory_property_data_source.dart';
import '../core/repositories/property_repository.dart';
import '../core/repositories/impl/property_repository_impl.dart';
import '../features/capture/di/capture_di.dart';

/// DI container
final GetIt sl = GetIt.instance;

/// Initialize dependency injection.
///
/// Registers common external dependencies and provides commented
/// examples for app-specific registrations.
///
/// Call `await initDi();` from `main()` before running the app.
Future<void> initDi({bool isTesting = false}) async {
  // External / third-party singletons
  // final SharedPreferences prefs = await SharedPreferences.getInstance();
  // getIt.registerSingleton<SharedPreferences>(prefs);

  final http.Client httpClient = http.Client();
  sl.registerSingleton<http.Client>(httpClient);

  // Database
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // Data sources
  // Use Drift for persistent storage (production)
  // Use InMemoryPropertyDataSource for testing
  if (isTesting) {
    sl.registerLazySingleton<PropertyDataSource>(
      () => InMemoryPropertyDataSource(),
    );
  } else {
    sl.registerLazySingleton<PropertyDataSource>(
      () => DriftPropertyDataSource(database: sl<AppDatabase>()),
    );
  }

  // Repositories
  sl.registerLazySingleton<PropertyRepository>(
    () => PropertyRepositoryImpl(dataSource: sl<PropertyDataSource>()),
  );

  // Features
  initCaptureFeature(sl);

  // Example app-specific registrations (replace with real implementations):
  //
  // Services / Clients
  // getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<http.Client>()));
  //
  // Repositories
  // getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(api: getIt<ApiClient>(), prefs: getIt<SharedPreferences>()));
  //
  // ViewModels / Blocs / Cubits
  // getIt.registerFactory(() => AuthViewModel(getIt<AuthRepository>()));
  //
  // If you need different registrations for tests, use `isTesting` flag
  // and register mocks instead.
}

/// Resets the DI container (useful in tests).
Future<void> resetDi() async {
  await sl.reset();
}
