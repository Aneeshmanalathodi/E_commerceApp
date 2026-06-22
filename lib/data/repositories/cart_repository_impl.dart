import 'package:ecommerceapp/domain/repositories/cart_repository.dart';
import '../datasources/local/cart_local_datasource.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/cart_entity.dart';
import '../../core/utils/logger.dart';
import '../models/cart/cart_item_model.dart';
import '../models/product/product_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<void> addToCart(CartItemEntity item) async {
    try {
      AppLogger.info('Adding to cart - product id: ${item.product.id}');
      
      final model = CartItemModel(
        product: ProductModel(
          id: item.product.id,
          title: item.product.title,
          price: item.product.price,
          description: item.product.description,
          category: item.product.category,
          image: item.product.image,
          rating: {
            'rate': item.product.rating,
            'count': item.product.ratingCount,
          },
        ),
        quantity: item.quantity,
      );
      await localDataSource.addToCart(model);
    } catch (e) {
      AppLogger.error('Error adding to cart', e);
      rethrow;
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      AppLogger.info('Clearing cart');
      await localDataSource.clearCart();
    } catch (e) {
      AppLogger.error('Error clearing cart', e);
      rethrow;
    }
  }

  @override
  Future<List<CartItemEntity>> getCart() async {
    try {
      AppLogger.info('Getting cart items');
      final items = await localDataSource.getCart();
      return items
          .map((model) => CartItemEntity(
            product: ProductEntity(
              id: model.product.id,
              title: model.product.title,
              price: model.product.price,
              description: model.product.description,
              category: model.product.category,
              rating: model.product.ratingValue,
              ratingCount: model.product.ratingCount,
              image: model.product.image,
            ),
            quantity: model.quantity,
          ))
          .toList();
    } catch (e) {
      AppLogger.error('Error getting cart', e);
      rethrow;
    }
  }

  @override
  Future<void> removeFromCart(int productId) async {
    try {
      AppLogger.info('Removing from cart - product id: $productId');
      await localDataSource.removeFromCart(productId);
    } catch (e) {
      AppLogger.error('Error removing from cart', e);
      rethrow;
    }
  }

  @override
  Future<void> saveCart(List<CartItemEntity> items) async {
    try {
      AppLogger.info('Saving cart with ${items.length} items');
      final models = items.map((entity) => CartItemModel(
        product: ProductModel(
          id: entity.product.id,
          title: entity.product.title,
          price: entity.product.price,
          description: entity.product.description,
          category: entity.product.category,
          image: entity.product.image,
          rating: {
            'rate': entity.product.rating,
            'count': entity.product.ratingCount,
          },
        ),
        quantity: entity.quantity,
      )).toList();
      await localDataSource.saveCart(models);
    } catch (e) {
      AppLogger.error('Error saving cart', e);
      rethrow;
    }
  }

  @override
  Future<void> updateCartItem(CartItemEntity item) async {
    try {
      AppLogger.info('Updating cart item - product id: ${item.product.id}');
      final model = CartItemModel(
        product: ProductModel(
          id: item.product.id,
          title: item.product.title,
          price: item.product.price,
          description: item.product.description,
          category: item.product.category,
          image: item.product.image,
          rating: {
            'rate': item.product.rating,
            'count': item.product.ratingCount,
          },
        ),
        quantity: item.quantity,
      );
      await localDataSource.updateCartItem(model);
    } catch (e) {
      AppLogger.error('Error updating cart item', e);
      rethrow;
    }
  }
}
