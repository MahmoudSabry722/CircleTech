class VoiceRecordingEntity {
  final String id;
  final String title;
  final String transcriptPreview;
  final String formattedDate;
  final int accuracy;

  const VoiceRecordingEntity({
    required this.id,
    required this.title,
    required this.transcriptPreview,
    required this.formattedDate,
    required this.accuracy,
  });

  // بيانات مبدئية مطابقة للتصميم لحين ربط الـ Logic وقاعدة البيانات
  static List<VoiceRecordingEntity> get sampleRecordings => const [
    VoiceRecordingEntity(
      id: 'rec_1',
      title: 'Meeting Notes',
      transcriptPreview: 'The project is on track and we will...',
      formattedDate: 'Nov 18, 2026 • 10:24 AM',
      accuracy: 98,
    ),
    VoiceRecordingEntity(
      id: 'rec_2',
      title: 'Ideas for Project',
      transcriptPreview: 'A great idea is to build a smart...',
      formattedDate: 'Nov 17, 2026 • 03:15 PM',
      accuracy: 96,
    ),
  ];
}