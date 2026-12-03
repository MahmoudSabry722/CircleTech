class ScannedDocumentEntity {
  final String id;
  final String title;
  final String previewText;
  final String formattedDate;
  final int accuracy;

  const ScannedDocumentEntity({
    required this.id,
    required this.title,
    required this.previewText,
    required this.formattedDate,
    required this.accuracy,
  });

  // بيانات مبدئية لعرض الـ UI لحين ربط قاعدة البيانات المحلية (Drift)
  static List<ScannedDocumentEntity> get sampleDocuments => const [
    ScannedDocumentEntity(
      id: '1',
      title: 'Project Plan',
      previewText: 'A simple project plan for next semester...',
      formattedDate: 'Nov 17, 2026 • 04:27 PM',
      accuracy: 96,
    ),
    ScannedDocumentEntity(
      id: '2',
      title: 'Algorithms Lecture 05',
      previewText: 'Dynamic programming memoization & tabulation notes...',
      formattedDate: 'Nov 24, 2026 • 11:15 AM',
      accuracy: 98,
    ),
  ];
}