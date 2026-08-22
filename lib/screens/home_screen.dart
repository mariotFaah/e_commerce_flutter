import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../providers/app_providers.dart';

const ink = Color(0xFF26302E);
const moss = Color(0xFF87978A);

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final cartCount =
        ref.watch(cartProvider).fold(0, (sum, line) => sum + line.quantity);
    return Scaffold(
      body: IndexedStack(index: tab, children: const [
        CatalogPage(),
        FavoritesPage(),
        CartPage(),
        ProfilePage()
      ]),
      bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (value) => setState(() => tab = value),
          destinations: [
            const NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                selectedIcon: Icon(Icons.grid_view),
                label: 'Shop'),
            const NavigationDestination(
                icon: Icon(Icons.bookmark_border),
                selectedIcon: Icon(Icons.bookmark),
                label: 'Saved'),
            NavigationDestination(
                icon: Badge(
                    isLabelVisible: cartCount > 0,
                    label: Text('$cartCount'),
                    child: const Icon(Icons.shopping_bag_outlined)),
                selectedIcon: const Icon(Icons.shopping_bag),
                label: 'Bag'),
            const NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile'),
          ]),
    );
  }
}

class CatalogPage extends ConsumerWidget {
  const CatalogPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(filteredProductsProvider);
    final categories = ref.watch(categoriesProvider);
    return SafeArea(
        child: CustomScrollView(slivers: [
      SliverToBoxAdapter(
          child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 8),
              child: Row(children: [
                const Expanded(
                    child: Text('MAISON\nMODERNE',
                        style: TextStyle(
                            fontSize: 20,
                            height: .9,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                            color: ink))),
                IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none)),
              ]))),
      SliverToBoxAdapter(
          child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Objects with\na point of view.',
                        style: TextStyle(
                            fontSize: 38,
                            height: 1.05,
                            fontWeight: FontWeight.w300,
                            color: ink)),
                    const SizedBox(height: 18),
                    TextField(
                        onChanged: (value) => ref
                            .read(searchQueryProvider.notifier)
                            .state = value,
                        decoration: InputDecoration(
                            hintText: 'Search the collection',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(2),
                                borderSide: BorderSide.none))),
                    const SizedBox(height: 16),
                    SizedBox(
                        height: 38,
                        child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: categories.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 8),
                            itemBuilder: (_, index) {
                              final category = categories[index];
                              final selected =
                                  ref.watch(selectedCategoryProvider) ==
                                      category;
                              return ChoiceChip(
                                  label: Text(category),
                                  selected: selected,
                                  onSelected: (_) => ref
                                      .read(selectedCategoryProvider.notifier)
                                      .state = category,
                                  selectedColor: ink,
                                  labelStyle: TextStyle(
                                      color: selected ? Colors.white : ink));
                            })),
                  ]))),
      SliverToBoxAdapter(
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(children: [
                const Text('Curated for you',
                    style: TextStyle(
                        fontSize: 21, fontWeight: FontWeight.w700, color: ink)),
                const Spacer(),
                PopupMenuButton<String>(
                    initialValue: ref.watch(sortOptionProvider),
                    onSelected: (value) =>
                        ref.read(sortOptionProvider.notifier).state = value,
                    itemBuilder: (_) => [
                          'Featured',
                          'Top rated',
                          'Price: low to high',
                          'Price: high to low'
                        ]
                            .map((value) =>
                                PopupMenuItem(value: value, child: Text(value)))
                            .toList(),
                    child: const Row(children: [
                      Text('Sort', style: TextStyle(color: moss)),
                      Icon(Icons.tune, size: 18, color: moss)
                    ]))
              ]))),
      products.when(
          data: (items) => items.isEmpty
              ? const SliverToBoxAdapter(
                  child: Padding(
                      padding: EdgeInsets.all(40),
                      child:
                          Center(child: Text('No pieces match your search.'))))
              : SliverPadding(
                  padding: const EdgeInsets.fromLTRB(22, 14, 22, 30),
                  sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                          (_, index) => ProductCard(product: items[index]),
                          childCount: items.length),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 20,
                              crossAxisSpacing: 14,
                              childAspectRatio: .68))),
          loading: () => const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator(color: moss))),
          error: (error, _) => SliverFillRemaining(
              child: Center(
                  child: Text('Could not load collection\n$error',
                      textAlign: TextAlign.center)))),
    ]));
  }
}

class ProductCard extends ConsumerWidget {
  const ProductCard({required this.product, super.key});
  final Product product;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(favoritesProvider).contains(product.id);
    return InkWell(
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ProductDetailPage(product: product))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
              child: Stack(children: [
            Container(
                decoration: BoxDecoration(
                    color: const Color(0xFFE5E0D7),
                    image: DecorationImage(
                        image: NetworkImage(product.imageUrl),
                        fit: BoxFit.cover))),
            if (product.isNew)
              const Positioned(
                  top: 10,
                  left: 10,
                  child: Chip(
                      label: Text('NEW'),
                      visualDensity: VisualDensity.compact)),
            Positioned(
                top: 4,
                right: 4,
                child: IconButton(
                    onPressed: () =>
                        ref.read(favoritesProvider.notifier).toggle(product.id),
                    icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border,
                        color: saved ? ink : Colors.white,
                        shadows: const [Shadow(blurRadius: 5)])))
          ])),
          const SizedBox(height: 9),
          Text(product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700, color: ink)),
          const SizedBox(height: 4),
          Row(children: [
            Text('\$${product.price.toStringAsFixed(0)}',
                style:
                    const TextStyle(color: moss, fontWeight: FontWeight.w700)),
            const Spacer(),
            Text('★ ${product.rating}',
                style: const TextStyle(fontSize: 12, color: ink))
          ]),
        ]));
  }
}

class ProductDetailPage extends ConsumerWidget {
  const ProductDetailPage({required this.product, super.key});
  final Product product;
  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
      appBar: AppBar(),
      body: ListView(children: [
        AspectRatio(
            aspectRatio: 1.1,
            child: Image.network(product.imageUrl, fit: BoxFit.cover)),
        Padding(
            padding: const EdgeInsets.all(24),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(product.category.toUpperCase(),
                  style: const TextStyle(
                      color: moss, letterSpacing: 1.4, fontSize: 12)),
              const SizedBox(height: 10),
              Text(product.name,
                  style: const TextStyle(
                      fontSize: 32, fontWeight: FontWeight.w700, color: ink)),
              const SizedBox(height: 12),
              Text('\$${product.price.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontSize: 20, color: moss, fontWeight: FontWeight.w700)),
              const SizedBox(height: 22),
              Text(product.description,
                  style: const TextStyle(height: 1.6, color: Colors.black54)),
              const SizedBox(height: 28),
              SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                      onPressed: () {
                        ref.read(cartProvider.notifier).add(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to your bag')));
                      },
                      style: FilledButton.styleFrom(
                          backgroundColor: ink,
                          shape: const RoundedRectangleBorder()),
                      child: const Text('Add to bag')))
            ]))
      ]));
}

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(favoritesProvider);
    final products = ref.watch(productsProvider);
    return SafeArea(
        child: products.when(
            data: (items) {
              final list = items.where((p) => saved.contains(p.id)).toList();
              return CustomScrollView(slivers: [
                const SliverAppBar(title: Text('Saved pieces'), floating: true),
                if (list.isEmpty)
                  const SliverFillRemaining(
                      child: Center(
                          child: Text('Your saved pieces will appear here.')))
                else
                  SliverPadding(
                      padding: const EdgeInsets.all(22),
                      sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                              (_, i) => ProductCard(product: list[i]),
                              childCount: list.length),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 20,
                                  crossAxisSpacing: 14,
                                  childAspectRatio: .68)))
              ]);
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) =>
                const Center(child: Text('Unable to load saved pieces'))));
  }
}

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lines = ref.watch(cartProvider);
    final cart = ref.read(cartProvider.notifier);
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 24, 22, 18),
            child: Text('Your bag',
                style: TextStyle(
                    fontSize: 30, fontWeight: FontWeight.w700, color: ink)),
          ),
          Expanded(
            child: lines.isEmpty
                ? const Center(
                    child: Text('Your bag is waiting for something beautiful.'))
                : ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    children: [
                      ...lines.map((line) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Row(
                              children: [
                                SizedBox(
                                    width: 88,
                                    height: 100,
                                    child: Image.network(line.product.imageUrl,
                                        fit: BoxFit.cover)),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(line.product.name,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              color: ink)),
                                      const SizedBox(height: 8),
                                      Text('\$${line.total.toStringAsFixed(0)}',
                                          style: const TextStyle(color: moss)),
                                      Row(children: [
                                        IconButton(
                                            onPressed: () =>
                                                cart.decrease(line.product),
                                            icon: const Icon(Icons.remove,
                                                size: 16)),
                                        Text('${line.quantity}'),
                                        IconButton(
                                            onPressed: () =>
                                                cart.add(line.product),
                                            icon: const Icon(Icons.add,
                                                size: 16)),
                                        const Spacer(),
                                        IconButton(
                                            onPressed: () =>
                                                cart.remove(line.product),
                                            icon: const Icon(
                                                Icons.delete_outline,
                                                size: 19)),
                                      ]),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )),
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        child: Row(children: [
                          const Text('Subtotal'),
                          const Spacer(),
                          Text('\$${cart.subtotal.toStringAsFixed(0)}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700))
                        ]),
                      ),
                      SizedBox(
                          height: 50,
                          child: FilledButton(
                              onPressed: () {},
                              style: FilledButton.styleFrom(
                                  backgroundColor: ink,
                                  shape: const RoundedRectangleBorder()),
                              child: const Text('Continue to checkout'))),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    return SafeArea(
        child: ListView(padding: const EdgeInsets.all(22), children: [
      const SizedBox(height: 20),
      const CircleAvatar(
          radius: 40,
          backgroundColor: moss,
          child:
              Text('CM', style: TextStyle(color: Colors.white, fontSize: 24))),
      const SizedBox(height: 16),
      Center(
          child: Text(profile['name']!,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.w700, color: ink))),
      Center(
          child: Text(profile['email']!,
              style: const TextStyle(color: Colors.black54))),
      const SizedBox(height: 35),
      Row(children: [
        Expanded(child: Stat(value: profile['orders']!, label: 'Orders')),
        Expanded(child: Stat(value: profile['points']!, label: 'Points'))
      ]),
      const SizedBox(height: 30),
      ...[
        'Personal details',
        'Order history',
        'Delivery addresses',
        'Help & support'
      ].map((label) => ListTile(
          title: Text(label),
          trailing: const Icon(Icons.arrow_forward_ios, size: 15),
          contentPadding: EdgeInsets.zero,
          onTap: () {}))
    ]));
  }
}

class Stat extends StatelessWidget {
  const Stat({required this.value, required this.label, super.key});
  final String value;
  final String label;
  @override
  Widget build(BuildContext context) => Column(children: [
        Text(value,
            style: const TextStyle(
                fontSize: 26, fontWeight: FontWeight.w700, color: ink)),
        Text(label, style: const TextStyle(color: moss))
      ]);
}
