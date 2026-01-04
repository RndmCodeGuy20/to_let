import 'package:get_it/get_it.dart';
import '../data/datasources/capture_datasource.dart';
import '../data/datasources/ocr_datasource.dart';
import '../data/repositories/capture_repository_impl.dart';
import '../domain/repositories/capture_repository.dart';
import '../domain/usecases/capture_from_camera_usecase.dart';
import '../domain/usecases/pick_from_gallery_usecase.dart';
import '../domain/usecases/process_image_with_ocr_usecase.dart';
import '../domain/usecases/request_permissions_usecase.dart';
import '../presentation/bloc/capture_bloc.dart';

/// Dependency injection setup for capture feature
void initCaptureFeature(GetIt sl) {
  // BLoC
  sl.registerFactory(
    () => CaptureBloc(
      captureFromCameraUseCase: sl(),
      pickFromGalleryUseCase: sl(),
      processImageWithOcrUseCase: sl(),
      requestPermissionsUseCase: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => CaptureFromCameraUseCase(sl()));
  sl.registerLazySingleton(() => PickFromGalleryUseCase(sl()));
  sl.registerLazySingleton(() => ProcessImageWithOcrUseCase(sl()));
  sl.registerLazySingleton(() => RequestPermissionsUseCase(sl()));

  // Repository
  sl.registerLazySingleton<CaptureRepository>(
    () => CaptureRepositoryImpl(captureDataSource: sl(), ocrDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<CaptureDataSource>(() => CaptureDataSourceImpl());
  sl.registerLazySingleton<OcrDataSource>(() => OcrDataSourceImpl());
}
