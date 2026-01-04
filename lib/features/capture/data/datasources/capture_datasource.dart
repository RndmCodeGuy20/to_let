import 'package:camera/camera.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/captured_image_model.dart';

abstract class CaptureDataSource {
  Future<CapturedImageModel> captureFromCamera();
  Future<CapturedImageModel> pickFromGallery();
  Future<Position> getCurrentLocation();
  Future<String> getAddressFromCoordinates(double latitude, double longitude);
  Future<bool> requestPermissions();
  Future<List<CameraDescription>> getAvailableCameras();
}

class CaptureDataSourceImpl implements CaptureDataSource {
  final ImagePicker _imagePicker;

  CaptureDataSourceImpl({ImagePicker? imagePicker})
    : _imagePicker = imagePicker ?? ImagePicker();

  @override
  Future<CapturedImageModel> captureFromCamera() async {
    final XFile? photo = await _imagePicker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.rear,
    );

    if (photo == null) {
      throw Exception('No image captured');
    }

    return await _createCapturedImageModel(photo.path);
  }

  @override
  Future<CapturedImageModel> pickFromGallery() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );

    if (image == null) {
      throw Exception('No image selected');
    }

    return await _createCapturedImageModel(image.path);
  }

  Future<CapturedImageModel> _createCapturedImageModel(String imagePath) async {
    try {
      final position = await getCurrentLocation();
      final address = await getAddressFromCoordinates(
        position.latitude,
        position.longitude,
      );

      return CapturedImageModel(
        imagePath: imagePath,
        capturedAt: DateTime.now(),
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
      );
    } catch (e) {
      return CapturedImageModel(
        imagePath: imagePath,
        capturedAt: DateTime.now(),
      );
    }
  }

  @override
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied');
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }

  @override
  Future<String> getAddressFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );

      if (placemarks.isEmpty) {
        return 'Unknown location';
      }

      final place = placemarks.first;
      final parts = [
        place.street,
        place.subLocality,
        place.locality,
        place.administrativeArea,
        place.postalCode,
      ].where((part) => part != null && part.isNotEmpty);

      return parts.join(', ');
    } catch (e) {
      throw Exception('Failed to get address: $e');
    }
  }

  @override
  Future<bool> requestPermissions() async {
    final cameraStatus = await Permission.camera.request();
    final locationStatus = await Permission.location.request();

    return cameraStatus.isGranted && locationStatus.isGranted;
  }

  @override
  Future<List<CameraDescription>> getAvailableCameras() async {
    return await availableCameras();
  }
}
