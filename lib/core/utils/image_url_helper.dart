class ImageUrlHelper {
  static const int _defaultWidth = 600;
  static const int _defaultHeight = 600;

  static String upgrade(
    String rawUrl, {
    int width = _defaultWidth,
    int height = _defaultHeight,
  }) {
    final trimmedUrl = rawUrl.trim();

    if (trimmedUrl.isEmpty) {
      return trimmedUrl;
    }

    final uri = Uri.tryParse(trimmedUrl);

    if (uri == null) {
      return trimmedUrl;
    }

    final scheme = uri.scheme.isEmpty ? 'https' : uri.scheme;

    if (!uri.host.contains('unsplash.com')) {
      return uri.replace(scheme: scheme).toString();
    }

    final queryParameters = <String, String>{
      ...uri.queryParameters,
      'auto': 'format',
      'fit': 'crop',
      'q': '80',
      'w': _largestDimension(uri.queryParameters['w'], width).toString(),
      'h': _largestDimension(uri.queryParameters['h'], height).toString(),
    };

    return uri
        .replace(scheme: scheme, queryParameters: queryParameters)
        .toString();
  }

  static int _largestDimension(String? currentValue, int targetValue) {
    final parsedValue = int.tryParse(currentValue ?? '');

    if (parsedValue == null || parsedValue < targetValue) {
      return targetValue;
    }

    return parsedValue;
  }
}
