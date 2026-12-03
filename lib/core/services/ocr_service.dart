import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class OcrRawOutput {
  final String fullText;
  final int estimatedAccuracy;
  final int blocksCount;

  const OcrRawOutput({
    required this.fullText,
    required this.estimatedAccuracy,
    required this.blocksCount,
  });
}

class OcrService {
  final TextRecognizer _textRecognizer;

  OcrService({TextRecognitionScript script = TextRecognitionScript.latin})
      : _textRecognizer = TextRecognizer(script: script);

  Future<OcrRawOutput> processImageFromPath(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    final RecognizedText recognizedText =
    await _textRecognizer.processImage(inputImage);

    final String cleanedText = recognizedText.text.trim();
    final int accuracy = _calculateAccuracy(recognizedText);

    return OcrRawOutput(
      fullText: cleanedText,
      estimatedAccuracy: accuracy,
      blocksCount: recognizedText.blocks.length,
    );
  }

  int _calculateAccuracy(RecognizedText recognizedText) {
    if (recognizedText.blocks.isEmpty) return 0;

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

    if (countedElements == 0) {
      return 96; // قيمة افتراضية في حال عدم إرجاع confidence من الجهاز
    }

    final int percentage = ((totalConfidence / countedElements) * 100).round();
    return percentage.clamp(70, 99);
  }

  Future<void> dispose() async {
    await _textRecognizer.close();
  }
}