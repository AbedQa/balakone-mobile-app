import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/models/product.dart';
import '../../../../core/services/cart_service.dart';
import '../../../checkout/presentation/pages/checkout_page.dart' hide CartItem;

class CartPage extends StatefulWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    _loadCartItems();
  }

  void _loadCartItems() {
    // Add some mock items to the cart service for demonstration
    final cartService = Provider.of<CartService>(context, listen: false);
    if (cartService.isEmpty) {
      cartService.addItem(
        const Product(
          id: '1',
          name: 'Regular Fit Slogan',
          description: 'Comfortable regular fit t-shirt with modern design',
          price: 1190,
          imageUrl:
              'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
          images: [
            'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400'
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
        size: 'M',
        color: 'Black',
      );
      cartService.addItem(
        const Product(
          id: '2',
          name: 'Classic Denim Jacket',
          description: 'Timeless denim jacket perfect for any season',
          price: 2500,
          imageUrl:
              'https://images.unsplash.com/photo-1544022613-e87ca75a784a?w=400',
          images: [
            'https://images.unsplash.com/photo-1544022613-e87ca75a784a?w=400'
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
        size: 'L',
        color: 'Blue',
      );
    }
  }

  void _updateQuantity(CartItem item, int newQuantity) {
    final cartService = Provider.of<CartService>(context, listen: false);
    cartService.updateQuantity(item, newQuantity);
  }

  void _removeItem(CartItem item) {
    final cartService = Provider.of<CartService>(context, listen: false);
    cartService.removeItem(item);
  }

  void _proceedToCheckout() {
    final cartService = Provider.of<CartService>(context, listen: false);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckoutPage(
          cartItems: cartService.items,
          subtotal: cartService.subtotal,
          shippingFee: cartService.shippingFee,
          total: cartService.total,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer<CartService>(
      builder: (context, cartService, child) {
        return Scaffold(
          appBar: CustomAppBar(
            title: l10n.myCart,
            actions: [
              if (cartService.items.isNotEmpty)
                TextButton(
                  onPressed: () {
                    cartService.clearCart();
                  },
                  child: Text(
                    l10n.clearAll,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
            ],
          ),
          body: cartService.items.isEmpty
              ? _buildEmptyCart(l10n)
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: cartService.items.length,
                        itemBuilder: (context, index) {
                          final item = cartService.items[index];
                          return _buildCartItem(item, l10n);
                        },
                      ),
                    ),
                    _buildCheckoutSection(l10n, cartService),
                  ],
                ),
        );
      },
    );
  }

  Widget _buildEmptyCart(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: Theme.of(context).textTheme.bodySmall?.color,
          ),
          const SizedBox(height: 16),
          Text(
            l10n.emptyCart,
            style: AppTextStyles.titleLarge.copyWith(
              color: Theme.of(context).textTheme.bodySmall?.color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.emptyCartMessage,
            style: AppTextStyles.bodyMedium.copyWith(
              color: Theme.of(context).textTheme.bodySmall?.color,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          CustomButton(
            text: l10n.startShopping,
            onPressed: () {
              // Navigate back to home
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(CartItem item, AppLocalizations l10n) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Product Image
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(item.product.imageUrl),
                fit: BoxFit.cover,
                onError: (exception, stackTrace) {
                  // Handle image loading error
                },
              ),
            ),
          ),

          const SizedBox(width: 10),

          // Product Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  item.product.brand,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${l10n.size}: ${item.selectedSize} | ${l10n.color}: ${item.selectedColor}',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        '\$${item.totalPrice.toStringAsFixed(0)}',
                        style: AppTextStyles.titleSmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    _buildQuantitySelector(item, l10n),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Remove Button
          IconButton(
            onPressed: () => _removeItem(item),
            icon: const Icon(
              Icons.delete_outline,
              color: AppColors.error,
              size: 20,
            ),
            constraints: const BoxConstraints(
              minWidth: 32,
              minHeight: 32,
            ),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildQuantitySelector(CartItem item, AppLocalizations l10n) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => _updateQuantity(item, item.quantity - 1),
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.remove,
              size: 16,
            ),
          ),
        ),
        Container(
          width: 32,
          height: 28,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppColors.border),
          ),
          child: Center(
            child: Text(
              item.quantity.toString(),
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () => _updateQuantity(item, item.quantity + 1),
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.add,
              size: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCheckoutSection(AppLocalizations l10n, CartService cartService) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(color: AppColors.border),
        ),
      ),
      child: Column(
        children: [
          // Order Summary
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.subtotal,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
              Text(
                '\$${cartService.subtotal.toStringAsFixed(0)}',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.shipping,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
              Text(
                '\$${cartService.shippingFee.toStringAsFixed(0)}',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.total,
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
              Text(
                '\$${cartService.total.toStringAsFixed(0)}',
                style: AppTextStyles.titleMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CustomButton(
            text: l10n.proceedToCheckout,
            onPressed: _proceedToCheckout,
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}
