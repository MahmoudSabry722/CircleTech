import 'package:camera/camera.dart';
import 'package:circle_tech/features/scanner_dashboard/domain/repositories/ocr_scanner_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'scanner_state.dart';

class ScannerCubit extends Cubit<ScannerState> {
  final OcrScannerRepository _repository;
  CameraController? _cameraController;
  bool _isFlashOn = false;

  ScannerCubit(this._repository) : super(const ScannerInitial());

  CameraController? get cameraController => _cameraController;

  Future<void> initCamera() async {
    emit(const ScannerCameraLoading());
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        emit(const ScannerError('No camera found on this device.'));
        return;
      }

      final backCamera = cameras.firstWhere(
            (cam) => cam.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      await _cameraController?.dispose();
      _cameraController = CameraController(
        backCamera,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      await _cameraController!.initialize();
      _isFlashOn = false;
      emit(ScannerCameraReady(isFlashOn: _isFlashOn));
    } catch (e) {
      emit(ScannerError('Failed to start camera: $e'));
    }
  }

  Future<void> toggleFlash() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return;

    try {
      _isFlashOn = !_isFlashOn;
      await controller.setFlashMode(
        _isFlashOn ? FlashMode.torch : FlashMode.off,
      );
      emit(ScannerCameraReady(isFlashOn: _isFlashOn));
    } catch (_) {
      // بعض الأجهزة لا تدعم الفلاش
    }
  }

  Future<void> captureAndRecognize() async {
    final controller = _cameraController;
    if (controller == null ||
        !controller.value.isInitialized ||
        controller.value.isTakingPicture) {
      return;
    }

    try {
      final XFile photo = await controller.takePicture();
      if (_isFlashOn) {
        await controller.setFlashMode(FlashMode.off);
        _isFlashOn = false;
      }
      await _processImagePath(photo.path);
    } catch (e) {
      emit(ScannerError('Failed to capture image: $e'));
    }
  }

  Future<void> pickFromGalleryAndRecognize() async {
    try {
      final String? imagePath = await _repository.pickImageFromGallery();
      if (imagePath == null) return; // المستخدم ألغى الاختيار
      await _processImagePath(imagePath);
    } catch (e) {
      emit(ScannerError('Failed to pick image: $e'));
    }
  }

  Future<void> _processImagePath(String imagePath) async {
    emit(ScannerProcessingImage(imagePath));
    try {
      final result = await _repository.extractTextFromImage(imagePath);
      if (!result.hasText) {
        emit(const ScannerError(
          'No clear text detected. Try better lighting or a closer angle.',
        ));
        return;
      }
      emit(ScannerSuccess(result));
    } catch (e) {
      emit(ScannerError('Text recognition failed: $e'));
    }
  }

  void resumePreview() {
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      emit(ScannerCameraReady(isFlashOn: _isFlashOn));
    } else {
      initCamera();
    }
  }

  @override
  Future<void> close() async {
    await _cameraController?.dispose();
    await _repository.dispose();
    return super.close();
  }
}