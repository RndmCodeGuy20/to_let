import '../repositories/capture_repository.dart';

class RequestPermissionsUseCase {
  final CaptureRepository _repository;

  RequestPermissionsUseCase(this._repository);

  Future<bool> call() async {
    return await _repository.requestPermissions();
  }
}
