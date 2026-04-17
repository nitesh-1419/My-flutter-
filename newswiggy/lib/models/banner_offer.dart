class BannerOffer {
  const BannerOffer({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.cta,
    required this.startColorValue,
    required this.endColorValue,
  });

  final String id;
  final String title;
  final String subtitle;
  final String badge;
  final String cta;
  final int startColorValue;
  final int endColorValue;
}
