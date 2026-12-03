import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

abstract class ScannerActionState {}

class ScannerInitial extends ScannerActionState {}

class CameraInitializing extends ScannerActionState {}

class CameraReady extends ScannerActionState {
  final CameraController controller;
  final bool isFlashOn;

  CameraReady(this.controller, {this.isFlashOn = false});
}

class ScanningImage extends ScannerActionState {
  final CameraController? controller;

  ScanningImage(this.controller);
}

class TextExtractedSuccess extends ScannerActionState {
  final CameraController? controller;
  final String extractedText;
  final int accuracy;
  final String imagePath;
  final bool hasValidText;

  TextExtractedSuccess({
    required this.controller,
    required this.extractedText,
    required this.accuracy,
    required this.imagePath,
    required this.hasValidText,
  });
}

class ScannerError extends ScannerActionState {
  final String message;

  ScannerError(this.message);
}

class ScannerActionCubit extends Cubit<ScannerActionState> {
  CameraController? _cameraController;
  final TextRecognizer _textRecognizer =
  TextRecognizer(script: TextRecognitionScript.latin);
  final ImagePicker _imagePicker = ImagePicker();
  bool _isFlashOn = false;
  bool _isPickingImage = false;

  ScannerActionCubit() : super(ScannerInitial());

  Future<void> initializeCamera() async {
    if (isClosed) return;
    emit(CameraInitializing());

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (!isClosed) emit(ScannerError('لا توجد كاميرا متاحة في الجهاز'));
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

      if (!isClosed) {
        emit(CameraReady(_cameraController!, isFlashOn: _isFlashOn));
      }
    } catch (e) {
      if (!isClosed) {
        emit(ScannerError('حدث خطأ أثناء تشغيل الكاميرا، تأكد من صلاحية الكاميرا.'));
      }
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
      if (!isClosed) {
        emit(CameraReady(controller, isFlashOn: _isFlashOn));
      }
    } catch (_) {}
  }

  Future<void> captureAndExtractText() async {
    final controller = _cameraController;
    if (controller == null ||
        !controller.value.isInitialized ||
        controller.value.isTakingPicture) {
      return;
    }

    emit(ScanningImage(controller));

    try {
      final XFile imageFile = await controller.takePicture();

      if (_isFlashOn) {
        await controller.setFlashMode(FlashMode.off);
        _isFlashOn = false;
      }

      await _processImageFile(imageFile.path);
    } catch (_) {
      await _handleExtractionFailure('فشل التقاط الصورة، حاول مرة أخرى.');
    }
  }

  Future<void> pickFromGalleryAndExtractText() async {
    if (_isPickingImage) return;
    _isPickingImage = true;

    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 92,
      );

      if (pickedFile == null) return;

      if (!isClosed) {
        emit(ScanningImage(_cameraController));
      }

      await _processImageFile(pickedFile.path);
    } on PlatformException catch (e) {
      if (e.code == 'channel-error') {
        await _handleExtractionFailure(
          'يرجى إيقاف التطبيق (Stop) وإعادة تشغيله (Run) لتفعيل المعرض.',
        );
      } else {
        await _handleExtractionFailure('تعذر فتح المعرض: ${e.message ?? e.code}');
      }
    } catch (_) {
      await _handleExtractionFailure('فشل استيراد الصورة من المعرض.');
    } finally {
      _isPickingImage = false;
    }
  }

  Future<void> _processImageFile(String imagePath) async {
    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final RecognizedText recognizedText =
      await _textRecognizer.processImage(inputImage);

      final String cleanedText = recognizedText.text.trim();
      final bool hasText = cleanedText.isNotEmpty;
      final int accuracy = hasText ? _calculateAccuracy(recognizedText) : 0;

      if (!isClosed) {
        emit(
          TextExtractedSuccess(
            controller: _cameraController,
            extractedText: hasText
                ? cleanedText
                : 'لم يتم العثور على نصوص واضحة في الصورة. جرب إضاءة أوضح أو زاوية أقرب.',
            accuracy: accuracy,
            imagePath: imagePath,
            hasValidText: hasText,
          ),
        );
      }
    } catch (_) {
      await _handleExtractionFailure('فشل استخراج النص من الصورة.');
    }
  }

  int _calculateAccuracy(RecognizedText recognizedText) {
    double totalConfidence = 0.0;
    int countedElements = 0;

    for (final block in recognizedText.blocks) {
      for (final line in block.lines) {
        for (final element in line.elements) {
          if (element.confidence != null) {
            totalConfidence += element.confidence!;
            countedElements++;
          }
        }
      }
    }

    if (countedElements == 0) return 96;
    return ((totalConfidence / countedElements) * 100).round().clamp(72, 99);
  }

  void updateExtractedText(String updatedText) {
    final currentState = state;
    if (currentState is TextExtractedSuccess && !isClosed) {
      emit(
        TextExtractedSuccess(
          controller: currentState.controller,
          extractedText: updatedText,
          accuracy: currentState.accuracy,
          imagePath: currentState.imagePath,
          hasValidText: updatedText.trim().isNotEmpty,
        ),
      );
    }
  }

  void resumeScanning() {
    if (isClosed) return;
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      emit(CameraReady(_cameraController!, isFlashOn: _isFlashOn));
    } else {
      initializeCamera();
    }
  }

  Future<void> _handleExtractionFailure(String errorMsg) async {
    if (isClosed) return;
    emit(ScannerError(errorMsg));
    await Future.delayed(const Duration(seconds: 2));
    if (!isClosed &&
        _cameraController != null &&
        _cameraController!.value.isInitialized) {
      emit(CameraReady(_cameraController!, isFlashOn: _isFlashOn));
    }
  }

  @override
  Future<void> close() async {
    await _cameraController?.dispose();
    await _textRecognizer.close();
    return super.close();
  }
}