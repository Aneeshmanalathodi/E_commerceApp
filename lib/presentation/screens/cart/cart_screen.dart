import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../config/theme/app_theme.dart';
import '../../../core/utils/extensions.dart';
import '../../providers/product_provider.dart';
import '../../widgets/common/cart_item_card.dart';
import '../../widgets/common/empty_state.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartNotifierProvider);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDarkMode
            ? AppColors.surfaceDark
            : AppColors.surfaceLight,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Shopping Cart',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: cartState.items.isEmpty
          ? EmptyStateWidget(
              title: 'Your Cart is Empty',
              subtitle: 'Browse our products and add items to your cart',
              icon: Icons.shopping_bag_outlined,
              onActionPressed: () => Navigator.pop(context),
              actionLabel: 'Start Shopping',
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(16),
                    children: [
                      ...cartState.items.map((item) {
                        return CartItemCard(
                          item: item,
                          onIncrement: () {
                            ref
                                .read(cartNotifierProvider.notifier)
                                .updateQuantity(
                                  item.product.id,
                                  item.quantity + 1,
                                );
                          },
                          onDecrement: () {
                            if (item.quantity > 1) {
                              ref
                                  .read(cartNotifierProvider.notifier)
                                  .updateQuantity(
                                    item.product.id,
                                    item.quantity - 1,
                                  );
                            }
                          },
                          onRemove: () {
                            ref
                                .read(cartNotifierProvider.notifier)
                                .removeFromCart(item.product.id);
                          },
                        );
                      }).toList(),
                    ],
                  ),
                ),
                // Cart Summary and Checkout
                Container(
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColors.surfaceDark
                        : AppColors.surfaceLight,
                    border: Border(
                      top: BorderSide(
                        color: isDarkMode
                            ? AppColors.borderDark
                            : AppColors.borderLight,
                      ),
                    ),
                  ),
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subtotal:',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDarkMode
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight,
                            ),
                          ),
                          Text(
                            cartState.totalPrice.toCurrency(),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Shipping:',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDarkMode
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight,
                            ),
                          ),
                          Text(
                            'Free',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.successLight,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Tax:',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDarkMode
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight,
                            ),
                          ),
                          Text(
                            (cartState.totalPrice * 0.1).toCurrency(),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Divider(height: 24),
                      // Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            (cartState.totalPrice * 1.1).toCurrency(),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryLight,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      // Checkout Button
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                ref
                                    .read(cartNotifierProvider.notifier)
                                    .clearCart();
                              },
                              child: Text('Clear Cart'),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Order placed successfully!'),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                ref
                                    .read(cartNotifierProvider.notifier)
                                    .clearCart();
                              },
                              child: Text('Checkout'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
