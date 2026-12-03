import 'package:circle_tech/core/services/ocr_service.dart';
import 'package:image_picker/image_picker.dart';
import '../../domain/entities/ocr_scan_result_entity.dart';

class OcrScannerRepository {
  final OcrService _ocrService;
  final ImagePicker _imagePicker;

  OcrScannerRepository({
    required OcrService ocrService,
    ImagePicker? imagePicker,
  })  : _ocrService = ocrService,
        _imagePicker = imagePicker ?? ImagePicker();

  Future<String?> pickImageFromGallery() async {
    final XFile? pickedFile = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 92,
    );
    return pickedFile?.path;
  }

  Future<OcrScanResultEntity> extractTextFromImage(String imagePath) async {
    final rawOutput = await _ocrService.processImageFromPath(imagePath);
    return OcrScanResultEntity(
      imagePath: imagePath,
      extractedText: rawOutput.fullText,
      accuracy: rawOutput.estimatedAccuracy,
      scannedAt: DateTime.now(),
    );
  }

  Future<void> dispose() => _ocrService.dispose();
}