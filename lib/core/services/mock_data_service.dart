import '../models/product.dart';
import '../models/category.dart';

class MockDataService {
  static List<Category> getCategories() {
    return [
      const Category(
        id: '1',
        name: 'All',
        imageUrl: '',
        productCount: 150,
        isSelected: true,
      ),
      const Category(
        id: '2',
        name: 'Men',
        imageUrl: '',
        productCount: 45,
        isSelected: false,
      ),
      const Category(
        id: '3',
        name: 'Women',
        imageUrl: '',
        productCount: 60,
        isSelected: false,
      ),
      const Category(
        id: '4',
        name: 'Kids',
        imageUrl: '',
        productCount: 25,
        isSelected: false,
      ),
      const Category(
        id: '5',
        name: 'Electronics',
        imageUrl: '',
        productCount: 20,
        isSelected: false,
      ),
    ];
  }

  static List<Product> getProducts() {
    return [
      const Product(
        id: '1',
        name: 'Regular Fit Slogan',
        description: 'Comfortable regular fit t-shirt with modern design',
        price: 1190,
        imageUrl:
            'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
        images: [
          'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
          'https://images.unsplash.com/photo-1503341504253-dff4815485f1?w=400',
        ],
        category: 'Men',
        brand: 'Nike',
        sizes: ['S', 'M', 'L', 'XL'],
        colors: ['Black', 'White', 'Blue'],
        rating: 4.5,
        reviewCount: 128,
        isInStock: true,
        isFavorite: false,
        tags: ['casual', 'cotton', 'comfortable'],
      ),
      const Product(
        id: '2',
        name: 'Classic Denim Jacket',
        description: 'Timeless denim jacket perfect for any season',
        price: 2500,
        imageUrl:
            'https://images.unsplash.com/photo-1544022613-e87ca75a784a?w=400',
        images: [
          'https://images.unsplash.com/photo-1544022613-e87ca75a784a?w=400',
          'https://images.unsplash.com/photo-1551698618-1dfe5d97d256?w=400',
        ],
        category: 'Men',
        brand: 'Levi\'s',
        sizes: ['S', 'M', 'L', 'XL', 'XXL'],
        colors: ['Blue', 'Black'],
        rating: 4.8,
        reviewCount: 89,
        isInStock: true,
        isFavorite: true,
        tags: ['denim', 'jacket', 'classic'],
      ),
      const Product(
        id: '3',
        name: 'Elegant Summer Dress',
        description: 'Light and breezy dress perfect for summer days',
        price: 1800,
        imageUrl:
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400',
        images: [
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400',
          'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=400',
        ],
        category: 'Women',
        brand: 'Zara',
        sizes: ['XS', 'S', 'M', 'L'],
        colors: ['Pink', 'White', 'Yellow'],
        rating: 4.3,
        reviewCount: 156,
        isInStock: true,
        isFavorite: false,
        tags: ['dress', 'summer', 'elegant'],
      ),
      const Product(
        id: '4',
        name: 'Kids Colorful T-Shirt',
        description: 'Fun and colorful t-shirt for active kids',
        price: 800,
        imageUrl:
            'https://images.unsplash.com/photo-1503341504253-dff4815485f1?w=400',
        images: [
          'https://images.unsplash.com/photo-1503341504253-dff4815485f1?w=400',
        ],
        category: 'Kids',
        brand: 'H&M',
        sizes: ['4Y', '6Y', '8Y', '10Y'],
        colors: ['Red', 'Blue', 'Green', 'Yellow'],
        rating: 4.6,
        reviewCount: 67,
        isInStock: true,
        isFavorite: false,
        tags: ['kids', 'colorful', 'cotton'],
      ),
      const Product(
        id: '5',
        name: 'Wireless Headphones',
        description: 'High-quality wireless headphones with noise cancellation',
        price: 3500,
        imageUrl:
            'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
        images: [
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
          'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=400',
        ],
        category: 'Electronics',
        brand: 'Sony',
        sizes: [],
        colors: ['Black', 'White', 'Blue'],
        rating: 4.7,
        reviewCount: 234,
        isInStock: false,
        isFavorite: true,
        tags: ['electronics', 'headphones', 'wireless'],
      ),
      const Product(
        id: '6',
        name: 'Sport Running Shoes',
        description: 'Comfortable running shoes for daily workouts',
        price: 4200,
        imageUrl:
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400',
        images: [
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400',
          'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=400',
        ],
        category: 'Men',
        brand: 'Adidas',
        sizes: ['7', '8', '9', '10', '11', '12'],
        colors: ['Black', 'White', 'Red'],
        rating: 4.9,
        reviewCount: 189,
        isInStock: true,
        isFavorite: false,
        tags: ['shoes', 'running', 'sport'],
      ),
    ];
  }

  static List<Product> getProductsByCategory(String categoryId) {
    final allProducts = getProducts();
    if (categoryId == '1') {
      // All
      return allProducts;
    }

    final categoryMap = {
      '2': 'Men',
      '3': 'Women',
      '4': 'Kids',
      '5': 'Electronics',
    };

    final categoryName = categoryMap[categoryId];
    if (categoryName == null) return allProducts;

    return allProducts
        .where((product) => product.category == categoryName)
        .toList();
  }
}
