import '../models/product.dart';

class ProductService {
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Classic White T-Shirt',
      description: 'Premium cotton t-shirt for everyday comfort',
      price: 29.99,
      imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
      categories: ['T-Shirts', 'Men'],
      sizes: ['S', 'M', 'L', 'XL'],
      colors: [
        ColorVariant(name: 'White', hexCode: '#FFFFFF', imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w-200'),
        ColorVariant(name: 'Black', hexCode: '#000000', imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w-200'),
      ],
      rating: 4.5,
      reviewCount: 128,
      isNew: true,
    ),
    Product(
      id: '2',
      name: 'Denim Jacket',
      description: 'Vintage style denim jacket with modern fit',
      price: 89.99,
      imageUrl: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=400',
      categories: ['Jackets', 'Men', 'Women'],
      sizes: ['M', 'L', 'XL'],
      colors: [
        ColorVariant(name: 'Blue', hexCode: '#1E3A8A', imageUrl: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=200'),
      ],
      rating: 4.7,
      reviewCount: 89,
    ),
    Product(
      id: '3',
      name: 'Summer Dress',
      description: 'Light and comfortable floral summer dress',
      price: 59.99,
      imageUrl: 'https://images.unsplash.com/photo-1567095761054-7a02e69e5c43?w=400',
      categories: ['Dresses', 'Women'],
      sizes: ['XS', 'S', 'M'],
      colors: [
        ColorVariant(name: 'Floral', hexCode: '#F472B6', imageUrl: 'https://images.unsplash.com/photo-1567095761054-7a02e69e5c43?w=200'),
        ColorVariant(name: 'Blue', hexCode: '#60A5FA', imageUrl: 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=200'),
      ],
      rating: 4.8,
      reviewCount: 156,
      isNew: true,
    ),
    Product(
      id: '4',
      name: 'Casual Pants',
      description: 'Comfortable chino pants for casual wear',
      price: 49.99,
      imageUrl: 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=400',
      categories: ['Pants', 'Men'],
      sizes: ['30', '32', '34', '36'],
      colors: [
        ColorVariant(name: 'Beige', hexCode: '#D4A574', imageUrl: 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=200'),
        ColorVariant(name: 'Navy', hexCode: '#1E3A8A', imageUrl: 'https://images.unsplash.com/photo-1594633313593-bab3825ddf41?w=200'),
      ],
      rating: 4.3,
      reviewCount: 67,
    ),
    Product(
      id: '5',
      name: 'Winter Sweater',
      description: 'Warm wool sweater for cold days',
      price: 79.99,
      imageUrl: 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400',
      categories: ['Sweaters', 'Men', 'Women'],
      sizes: ['S', 'M', 'L', 'XL'],
      colors: [
        ColorVariant(name: 'Gray', hexCode: '#6B7280', imageUrl: 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=200'),
        ColorVariant(name: 'Red', hexCode: '#DC2626', imageUrl: 'https://images.unsplash.com/photo-1574180045827-681f8a1a9622?w=200'),
      ],
      rating: 4.6,
      reviewCount: 92,
    ),
    Product(
      id: '6',
      name: 'Formal Shirt',
      description: 'Classic fit formal shirt for office wear',
      price: 44.99,
      imageUrl: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400',
      categories: ['Shirts', 'Men'],
      sizes: ['S', 'M', 'L', 'XL'],
      colors: [
        ColorVariant(name: 'White', hexCode: '#FFFFFF', imageUrl: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=200'),
        ColorVariant(name: 'Blue', hexCode: '#3B82F6', imageUrl: 'https://images.unsplash.com/photo-1589310243389-96a5483213a8?w=200'),
      ],
      rating: 4.4,
      reviewCount: 113,
    ),
  ];

  List<Product> get products => _products;

  List<Product> get featuredProducts =>
      _products.where((product) => product.isNew).toList();

  List<Product> getProductsByCategory(String category) {
    return _products
        .where((product) => product.categories.contains(category))
        .toList();
  }

  List<String> get categories {
    final allCategories = _products.expand((product) => product.categories);
    return allCategories.toSet().toList();
  }

  Product getProductById(String id) {
    return _products.firstWhere((product) => product.id == id);
  }
}