class OnboardingItemModel {
  final String stepTag;
  final String title;
  final String description;

  const OnboardingItemModel({
    required this.stepTag,
    required this.title,
    required this.description,
  });

  static const List<OnboardingItemModel> items = [
    OnboardingItemModel(
      stepTag: 'CAPTURE  ·  01',
      title: 'Paper ideas,\nmade searchable.',
      description:
      'Scan any handwritten page and let CircleTech turn it into clean, editable digital text in seconds.',
    ),
    OnboardingItemModel(
      stepTag: 'CONNECT  ·  02',
      title: 'Every stroke,\nperfectly in sync.',
      description:
      'Write naturally with your smart pen while CircleTech captures coordinates, shapes and audio in real time.',
    ),
    OnboardingItemModel(
      stepTag: 'UNDERSTAND  ·  03',
      title: 'Your notes can\nthink with you.',
      description:
      'Summarize lectures, explain diagrams and turn scattered thoughts into your next clear action.',
    ),
  ];
}