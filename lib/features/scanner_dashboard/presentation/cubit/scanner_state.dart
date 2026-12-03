import '../../domain/entities/ocr_scan_result_entity.dart';

abstract class ScannerState {
  const ScannerState();
}

class ScannerInitial extends ScannerState {
  const ScannerInitial();
}

class ScannerCameraLoading extends ScannerState {
  const ScannerCameraLoading();
}

class ScannerCameraReady extends ScannerState {
  final bool isFlashOn;
  const ScannerCameraReady({this.isFlashOn = false});
}

class ScannerProcessingImage extends ScannerState {
  final String imagePath;
  const ScannerProcessingImage(this.imagePath);
}

class ScannerSuccess extends ScannerState {
  final OcrScanResultEntity result;
  const ScannerSuccess(this.result);
}

class ScannerError extends ScannerState {
  final String message;
  const ScannerError(this.message);
}