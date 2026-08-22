import '../models/product.dart';

class ProductRepository {
  Future<List<Product>> fetchProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return const [
      Product(
        id: '1',
        name: 'Linen lounge chair',
        category: 'Furniture',
        description:
            'A sculptural lounge chair with a soft linen finish. Designed for slow mornings and long conversations.',
        price: 289,
        rating: 4.9,
        imageUrl:
            'https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=900',
        colors: ['#D9C9B8', '#2E3433'],
        isNew: true,
      ),
      Product(
        id: '2',
        name: 'Forma table lamp',
        category: 'Lighting',
        description:
            'A warm, portable glow in powder-coated metal. Its quiet silhouette fits wherever life happens.',
        price: 128,
        rating: 4.8,
        imageUrl:
            'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=900',
        colors: ['#E3B65C', '#D5D1C8'],
      ),
      Product(
        id: '3',
        name: 'Arc ceramic vase',
        category: 'Decor',
        description:
            'Hand-finished ceramic with an asymmetric opening. A small object with a strong point of view.',
        price: 76,
        rating: 4.7,
        imageUrl:
            'https://images.unsplash.com/photo-1612196808214-b8e1d6145a8c?w=900',
        colors: ['#E7DED2', '#849B91'],
      ),
      Product(
        id: '4',
        name: 'No. 04 sideboard',
        category: 'Furniture',
        description:
            'Solid oak storage with considered proportions and brushed brass details.',
        price: 640,
        rating: 4.9,
        imageUrl:
            'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=900',
        colors: ['#A9784F', '#EFE8DD'],
      ),
      Product(
        id: '5',
        name: 'Dune wool throw',
        category: 'Textiles',
        description:
            'A generously sized wool throw woven in a sun-washed palette for effortless layering.',
        price: 94,
        rating: 4.6,
        imageUrl:
            'https://images.unsplash.com/photo-1583845112203-454c2a50b9e5?w=900',
        colors: ['#CDBCA2', '#82918B'],
        isNew: true,
      ),
      Product(
        id: '6',
        name: 'Noma dining chair',
        category: 'Furniture',
        description:
            'Comfort-first dining seating with a curved back and tactile boucle upholstery.',
        price: 198,
        rating: 4.8,
        imageUrl:
            'https://images.unsplash.com/photo-1503602642458-232111445657?w=900',
        colors: ['#F1EDE5', '#A4B4AD'],
      ),
      Product(
        id: '7',
        name: 'Sola wall mirror',
        category: 'Decor',
        description:
            'An arch-shaped mirror that opens up a room while keeping its own quiet presence.',
        price: 175,
        rating: 4.7,
        imageUrl:
            'https://images.unsplash.com/photo-1618220179428-22790b461013?w=900',
        colors: ['#C9B49A', '#3B4844'],
      ),
      Product(
        id: '8',
        name: 'Mori pendant',
        category: 'Lighting',
        description:
            'Layered paper and natural fiber create a soft, ambient halo above your table.',
        price: 219,
        rating: 4.9,
        imageUrl:
            'https://images.unsplash.com/photo-1524484485831-a92ffc0de03f?w=900',
        colors: ['#EADFCF', '#A67C52'],
      ),
    ];
  }
}
