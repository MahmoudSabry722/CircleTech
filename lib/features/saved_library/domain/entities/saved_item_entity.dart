enum SavedCategory { documents, recordings, chats }

enum SavedBadgeType { ocr, text, pdf, audio, chat }

class SavedItemEntity {
  final String id;
  final String title;
  final String preview;
  final String formattedDate;
  final int accuracy;
  final SavedCategory category;
  final SavedBadgeType badgeType;
  final bool isDownloadStyle; // لتمييز كارت PDF بأزرار (View, Share, Download, More)

  const SavedItemEntity({
    required this.id,
    required this.title,
    required this.preview,
    required this.formattedDate,
    required this.accuracy,
    required this.category,
    required this.badgeType,
    this.isDownloadStyle = false,
  });

  static List<SavedItemEntity> get sampleItems => const [
    // Documents
    SavedItemEntity(
      id: 'doc_1',
      title: 'Design Thinking',
      preview: 'Empathy helps us understand real user needs...',
      formattedDate: 'Nov 18, 2026 • 09:12 AM',
      accuracy: 98,
      category: SavedCategory.documents,
      badgeType: SavedBadgeType.ocr,
    ),
    SavedItemEntity(
      id: 'doc_2',
      title: 'Project Plan',
      preview: 'A simple project plan for next semester...',
      formattedDate: 'Nov 17, 2026 • 04:27 PM',
      accuracy: 96,
      category: SavedCategory.documents,
      badgeType: SavedBadgeType.text,
    ),
    SavedItemEntity(
      id: 'doc_3',
      title: 'Marketing Strategy',
      preview: 'Key strategies for growth and success...',
      formattedDate: 'Nov 15, 2026 • 11:20 AM',
      accuracy: 97,
      category: SavedCategory.documents,
      badgeType: SavedBadgeType.pdf,
      isDownloadStyle: true,
    ),

    // Recordings
    SavedItemEntity(
      id: 'rec_1',
      title: 'Meeting Notes',
      preview: 'The project is on track and we will...',
      formattedDate: 'Nov 18, 2026 • 10:24 AM',
      accuracy: 98,
      category: SavedCategory.recordings,
      badgeType: SavedBadgeType.audio,
    ),
    SavedItemEntity(
      id: 'rec_2',
      title: 'Ideas for Project',
      preview: 'A great idea is to build a smart...',
      formattedDate: 'Nov 17, 2026 • 03:15 PM',
      accuracy: 96,
      category: SavedCategory.recordings,
      badgeType: SavedBadgeType.audio,
    ),

    // Chats
    SavedItemEntity(
      id: 'chat_1',
      title: 'Design Thinking Summary',
      preview: 'Key takeaways and study bullet points...',
      formattedDate: 'Nov 18, 2026 • 11:05 AM',
      accuracy: 99,
      category: SavedCategory.chats,
      badgeType: SavedBadgeType.chat,
    ),
    SavedItemEntity(
      id: 'chat_2',
      title: 'Algorithms Revision Q&A',
      preview: 'Difference between memoization and tabulation...',
      formattedDate: 'Nov 16, 2026 • 08:40 PM',
      accuracy: 99,
      category: SavedCategory.chats,
      badgeType: SavedBadgeType.chat,
    ),
  ];
}