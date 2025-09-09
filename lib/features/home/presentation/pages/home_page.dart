import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/category.dart';
import '../../../../core/models/product.dart';
import '../../../../core/providers/firebase_provider.dart';
import '../../../../core/services/cart_service.dart';
import '../../../../core/services/mock_data_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/cart_badge.dart';
import '../../../../core/widgets/category_chip.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/product_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../account/presentation/pages/account_page.dart';
import '../../../cart/presentation/pages/cart_page.dart';
import '../../../product/presentation/pages/product_details_page.dart';
import '../../../search/presentation/pages/search_page.dart';
import '../../../wishlist/presentation/pages/wishlist_page.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  List<Category> _categories = [];
  List<Product> _products = [];
  String _selectedCategoryId = '1';
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.discover,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SearchPage(),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Navigate to notifications page
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Consumer<FirebaseProvider>(
        builder: (context, firebaseProvider, child) {
          return Column(
            children: [
              // Categories
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: _categories.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 8),
                            Text(
                                'Loading categories... (${_categories.length})'),
                          ],
                        ),
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          print('Building category chip: ${category.name}');
                          return CategoryChip(
                            category: category,
                            onTap: () => _onCategorySelected(category.id),
                          );
                        },
                      ),
              ),
              // Products Grid
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _products.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 64,
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.color,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No products found',
                                  style: AppTextStyles.titleMedium.copyWith(
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.color,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.all(16),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.7,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                            itemCount: _products.length,
                            itemBuilder: (context, index) {
                              final product = _products[index];
                              return ProductCard(
                                product: product,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ProductDetailsPage(product: product),
                                    ),
                                  );
                                },
                                onFavoriteToggle: () =>
                                    _onProductFavoriteToggle(
                                        product, firebaseProvider),
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    // Use post-frame callback to avoid setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() async {
    print('_loadData() called');
    // Load mock data immediately to ensure UI shows content
    setState(() {
      _categories = MockDataService.getCategories();
      _products = MockDataService.getProducts();
      _isLoading = false;
    });
    print(
        'Initial mock data loaded: ${_categories.length} categories, ${_products.length} products');

    // Then try to load from Firebase in the background
    try {
      final firebaseProvider =
          Provider.of<FirebaseProvider>(context, listen: false);

      // Try to load categories and products from Firebase
      final categories = await firebaseProvider.getCategories();
      final products =
          await firebaseProvider.getProductsByCategory(_selectedCategoryId);

      if (mounted && (categories.isNotEmpty || products.isNotEmpty)) {
        setState(() {
          _categories = categories.isNotEmpty ? categories : _categories;
          _products = products.isNotEmpty ? products : _products;
        });
        print(
            'Data updated from Firebase: ${_categories.length} categories, ${_products.length} products');
      }
    } catch (e) {
      print('Error loading from Firebase: $e, keeping mock data');
    }
  }

  void _onCategorySelected(String categoryId) async {
    setState(() {
      _selectedCategoryId = categoryId;
      _categories = _categories.map((category) {
        return category.copyWith(
          isSelected: category.id == categoryId,
        );
      }).toList();
      _isLoading = true;
    });

    try {
      final firebaseProvider =
          Provider.of<FirebaseProvider>(context, listen: false);
      final products = await firebaseProvider.getProductsByCategory(categoryId);

      if (mounted) {
        setState(() {
          _products = products;
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading products for category $categoryId: $e');
      if (mounted) {
        setState(() {
          _products = MockDataService.getProductsByCategory(categoryId);
          _isLoading = false;
        });
        print(
            'Fallback mock data loaded: ${_products.length} products for category $categoryId');
      }
    }
  }

  void _onProductFavoriteToggle(
      Product product, FirebaseProvider firebaseProvider) {
    firebaseProvider.toggleFavorite(product.id, !product.isFavorite);
  }
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DiscoverPage(),
    const SearchPage(),
    const CartPage(),
    const WishlistPage(),
    const AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Theme.of(context).textTheme.bodySmall?.color,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.search_outlined),
            activeIcon: const Icon(Icons.search),
            label: l10n.search,
          ),
          BottomNavigationBarItem(
            icon: Consumer<CartService>(
              builder: (context, cartService, child) {
                return CartBadge(
                  count: cartService.itemCount,
                  child: const Icon(Icons.shopping_cart_outlined),
                );
              },
            ),
            activeIcon: Consumer<CartService>(
              builder: (context, cartService, child) {
                return CartBadge(
                  count: cartService.itemCount,
                  child: const Icon(Icons.shopping_cart),
                );
              },
            ),
            label: l10n.cart,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite_outline),
            activeIcon: const Icon(Icons.favorite),
            label: l10n.saved,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: l10n.account,
          ),
        ],
      ),
    );
  }
}
