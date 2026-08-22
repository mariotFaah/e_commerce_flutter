import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/product_repository.dart';
import '../models/product.dart';
import 'cart_notifier.dart';
import 'favorites_notifier.dart';

final productRepositoryProvider = Provider<ProductRepository>(
  (ref) => ProductRepository(),
);
final productsProvider = FutureProvider<List<Product>>(
  (ref) => ref.watch(productRepositoryProvider).fetchProducts(),
);
final searchQueryProvider = StateProvider<String>((ref) => '');
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');
final sortOptionProvider = StateProvider<String>((ref) => 'Featured');
final categoriesProvider = Provider<List<String>>(
  (ref) => const ['All', 'Furniture', 'Lighting', 'Decor', 'Textiles'],
);

final filteredProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final products = ref.watch(productsProvider);
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();
  final category = ref.watch(selectedCategoryProvider);
  final sort = ref.watch(sortOptionProvider);
  return products.whenData((items) {
    final filtered = items
        .where(
          (product) =>
              (product.name.toLowerCase().contains(query) ||
                  product.category.toLowerCase().contains(query)) &&
              (category == 'All' || product.category == category),
        )
        .toList();
    if (sort == 'Price: low to high') {
      filtered.sort((a, b) => a.price.compareTo(b.price));
    }
    if (sort == 'Price: high to low') {
      filtered.sort((a, b) => b.price.compareTo(a.price));
    }
    if (sort == 'Top rated') {
      filtered.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return filtered;
  });
});

final cartProvider = StateNotifierProvider<CartNotifier, List<CartLine>>(
  (ref) => CartNotifier(),
);

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, Set<String>>(
  (ref) => FavoritesNotifier(),
);
final profileProvider = Provider<Map<String, String>>(
  (ref) => const {
    'name': 'Camille Martin',
    'email': 'camille@example.com',
    'orders': '12',
    'points': '840',
  },
);
