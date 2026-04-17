class Category {
  const Category({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.accentColorValue,
    required this.highlightColorValue,
    this.imageUrl = '',
  });

  final String id;
  final String title;
  final String subtitle;
  final String emoji;
  final int accentColorValue;
  final int highlightColorValue;
  final String imageUrl;

  String get name => title;
}
