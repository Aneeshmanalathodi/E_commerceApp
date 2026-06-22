import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/cart/cart_item_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/utils/logger.dart';

abstract class CartLocalDataSource {
  Future<void> saveCart(List<CartItemModel> items);
  Future<List<CartItemModel>> getCart();
  Future<void> clearCart();
  Future<void> addToCart(CartItemModel item);
  Future<void> removeFromCart(int productId);
  Future<void> updateCartItem(CartItemModel item);
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final Box cartBox;

  CartLocalDataSourceImpl({required this.cartBox});

  @override
  Future<void> saveCart(List<CartItemModel> items) async {
    try {
      AppLogger.info('Saving cart with ${items.length} items');
      final cartData = items.map((item) => item.toJson()).toList();
      await cartBox.put(AppConstants.cartKey, jsonEncode(cartData));
      AppLogger.info('Cart saved successfully');
    } catch (e) {
      AppLogger.error('Error saving cart', e);
      throw CacheException(message: 'Failed to save cart: $e');
    }
  }

  @override
  Future<List<CartItemModel>> getCart() async {
    try {
      AppLogger.info('Retrieving cart from local storage');
      final cartJson = cartBox.get(AppConstants.cartKey) as String?;

      if (cartJson == null || cartJson.isEmpty) {
        AppLogger.info('Cart is empty');
        return [];
      }

      final List<dynamic> decoded = jsonDecode(cartJson);
      final items = decoded
          .map((item) => CartItemModel.fromJson(item as Map<String, dynamic>))
          .toList();

      AppLogger.info('Retrieved ${items.length} items from cart');
      return items;
    } catch (e) {
      AppLogger.error('Error retrieving cart', e);
      throw CacheException(message: 'Failed to retrieve cart: $e');
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      AppLogger.info('Clearing cart');
      await cartBox.delete(AppConstants.cartKey);
      AppLogger.info('Cart cleared successfully');
    } catch (e) {
      AppLogger.error('Error clearing cart', e);
      throw CacheException(message: 'Failed to clear cart: $e');
    }
  }

  @override
  Future<void> addToCart(CartItemModel item) async {
    try {
      AppLogger.info('Adding product ${item.product.id} to cart');
      final items = await getCart();

      final existingIndex = items.indexWhere(
        (i) => i.product.id == item.product.id,
      );

      if (existingIndex >= 0) {
        items[existingIndex] = items[existingIndex].copyWith(
          quantity: items[existingIndex].quantity + item.quantity,
        );
      } else {
        items.add(item);
      }

      await saveCart(items);
      AppLogger.info('Product added to cart successfully');
    } catch (e) {
      AppLogger.error('Error adding to cart', e);
      throw CacheException(message: 'Failed to add to cart: $e');
    }
  }

  @override
  Future<void> removeFromCart(int productId) async {
    try {
      AppLogger.info('Removing product $productId from cart');
      final items = await getCart();
      items.removeWhere((item) => item.product.id == productId);
      await saveCart(items);
      AppLogger.info('Product removed from cart successfully');
    } catch (e) {
      AppLogger.error('Error removing from cart', e);
      throw CacheException(message: 'Failed to remove from cart: $e');
    }
  }

  @override
  Future<void> updateCartItem(CartItemModel item) async {
    try {
      AppLogger.info('Updating product ${item.product.id} in cart');
      final items = await getCart();
      final index = items.indexWhere((i) => i.product.id == item.product.id);

      if (index >= 0) {
        items[index] = item;
        await saveCart(items);
        AppLogger.info('Cart item updated successfully');
      } else {
        throw CacheException(message: 'Product not found in cart');
      }
    } catch (e) {
      AppLogger.error('Error updating cart item', e);
      throw CacheException(message: 'Failed to update cart item: $e');
    }
  }
}
