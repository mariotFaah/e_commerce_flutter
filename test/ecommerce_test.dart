import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:maison_moderne/data/product_repository.dart';
import 'package:maison_moderne/models/product.dart';
import 'package:maison_moderne/providers/app_providers.dart';

const testProduct = Product(
  id: 'test-1',
  name: 'Test chair',
  category: 'Furniture',
  description: 'A test product.',
  price: 100,
  rating: 4.5,
  imageUrl: 'https://example.com/chair.jpg',
  colors: ['#FFFFFF'],
);

void main() {
  group('ProductRepository', () {
    test('returns the mocked catalog', () async {
      final products = await ProductRepository().fetchProducts();

      expect(products, hasLength(8));
      expect(products.first.name, 'Linen lounge chair');
    });
  });

  group('CartNotifier', () {
    test('adds quantities and calculates subtotal', () {
      final cart = CartNotifier();

      cart.add(testProduct);
      cart.add(testProduct);

      expect(cart.state.single.quantity, 2);
      expect(cart.itemCount, 2);
      expect(cart.subtotal, 200);
    });

    test('decreases then removes the last item', () {
      final cart = CartNotifier();
      cart.add(testProduct);
      cart.add(testProduct);

      cart.decrease(testProduct);
      expect(cart.state.single.quantity, 1);

      cart.decrease(testProduct);
      expect(cart.state, isEmpty);
    });
  });

  test('filtered products apply search, category, and sorting', () async {
    final container = ProviderContainer(overrides: [
      productsProvider.overrideWith((ref) async => [
            testProduct,
            const Product(
                id: 'test-2',
                name: 'Lamp',
                category: 'Lighting',
                description: 'Light',
                price: 50,
                rating: 4.9,
                imageUrl: '',
                colors: []),
          ]),
    ]);
    addTearDown(container.dispose);

    container.read(searchQueryProvider.notifier).state = 'lamp';
    container.read(sortOptionProvider.notifier).state = 'Price: low to high';
    await container.read(productsProvider.future);
    final result = container.read(filteredProductsProvider);

    expect(result.hasValue, isTrue);
    expect(result.value!.single.name, 'Lamp');
    expect(result.value!.single.price, 50);
  });
}
