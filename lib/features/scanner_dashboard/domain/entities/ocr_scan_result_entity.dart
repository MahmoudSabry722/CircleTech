class OcrScanResultEntity {
  final String imagePath;
  final String extractedText;
  final int accuracy;
  final DateTime scannedAt;

  const OcrScanResultEntity({
    required this.imagePath,
    required this.extractedText,
    required this.accuracy,
    required this.scannedAt,
  });

  bool get hasText => extractedText.trim().isNotEmpty;
}