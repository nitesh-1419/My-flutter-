import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/banner_offer.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../services/catalog_service.dart';

final catalogViewModelProvider =
    StateNotifierProvider<CatalogViewModel, CatalogState>((ref) {
  return CatalogViewModel(ref.read(catalogServiceProvider));
});

class CatalogState {
  const CatalogState({
    this.isLoading = false,
    this.products = const [],
    this.categories = const [],
    this.banners = const [],
    this.errorMessage,
    this.hasLoaded = false,
  });

  final bool isLoading;
  final List<Product> products;
  final List<Category> categories;
  final List<BannerOffer> banners;
  final String? errorMessage;
  final bool hasLoaded;

  List<Product> get featuredProducts =>
      products.where((product) => product.isPopular).toList();

  List<Product> get bestDeals =>
      products.where((product) => product.discount >= 15).take(8).toList();

  CatalogState copyWith({
    bool? isLoading,
    List<Product>? products,
    List<Category>? categories,
    List<BannerOffer>? banners,
    String? errorMessage,
    bool clearError = false,
    bool? hasLoaded,
  }) {
    return CatalogState(
      isLoading: isLoading ?? this.isLoading,
      products: products ?? this.products,
      categories: categories ?? this.categories,
      banners: banners ?? this.banners,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      hasLoaded: hasLoaded ?? this.hasLoaded,
    );
  }
}

class CatalogViewModel extends StateNotifier<CatalogState> {
  CatalogViewModel(this._catalogService) : super(const CatalogState());

  final CatalogService _catalogService;

  Future<void> loadCatalog() async {
    if (state.hasLoaded) {
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final products = await _catalogService.loadProducts();
      final categories = _catalogService.buildCategories();
      final banners = _catalogService.buildBanners();

      state = state.copyWith(
        isLoading: false,
        products: products,
        categories: categories,
        banners: banners,
        hasLoaded: true,
        clearError: true,
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'We could not load the catalog right now.',
      );
    }
  }

  List<Product> searchProducts(String query, {String? category}) {
    final normalized = query.trim().toLowerCase();
    Iterable<Product> filtered = state.products;

    if (category != null) {
      filtered = filtered.where((product) => product.category == category);
    }

    if (normalized.isEmpty) {
      return filtered.toList();
    }

    return filtered
        .where(
          (product) =>
              product.name.toLowerCase().contains(normalized) ||
              product.description.toLowerCase().contains(normalized) ||
              product.category.toLowerCase().contains(normalized),
        )
        .toList();
  }
}
