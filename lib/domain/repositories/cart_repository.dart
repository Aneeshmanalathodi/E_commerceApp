import '../../domain/entities/cart_entity.dart';

abstract class CartRepository {
  Future<void> saveCart(List<CartItemEntity> items);
  Future<List<CartItemEntity>> getCart();
  Future<void> clearCart();
  Future<void> addToCart(CartItemEntity item);
  Future<void> removeFromCart(int productId);
  Future<void> updateCartItem(CartItemEntity item);
}
