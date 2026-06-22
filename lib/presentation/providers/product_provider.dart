import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/cart_entity.dart';
import '../../core/utils/logger.dart';
import 'repository_providers.dart';

// State classes
class ProductState {
  final List<ProductEntity> products;
  final bool isLoading;
  final String? error;
  final String searchQuery;
  final String? selectedCategory;

  ProductState({
    this.products = const [],
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
    this.selectedCategory,
  });

  ProductState copyWith({
    List<ProductEntity>? products,
    bool? isLoading,
    String? error,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return ProductState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class CartState {
  final List<CartItemEntity> items;
  final bool isLoading;
  final String? error;

  CartState({this.items = const [], this.isLoading = false, this.error});

  double get totalPrice =>
      items.fold(0.0, (sum, item) => sum + item.totalPrice);

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  CartState copyWith({
    List<CartItemEntity>? items,
    bool? isLoading,
    String? error,
  }) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class ProductNotifier extends StateNotifier<ProductState> {
  final productRepository;

  ProductNotifier(this.productRepository) : super(ProductState());

  Future<void> getProducts({String? category, String? searchQuery}) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      AppLogger.info('Fetching products...');
      final products = await productRepository.getProducts(
        category: category,
        searchQuery: searchQuery,
      );
      state = state.copyWith(
        products: products,
        isLoading: false,
        searchQuery: searchQuery ?? '',
        selectedCategory: category,
      );
    } catch (e) {
      AppLogger.error('Error fetching products', e);
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> searchProducts(String query) async {
    await getProducts(category: state.selectedCategory, searchQuery: query);
  }

  Future<void> filterByCategory(String category) async {
    await getProducts(category: category, searchQuery: state.searchQuery);
  }

  void clearFilters() {
    state = ProductState();
  }
}

class CartNotifier extends StateNotifier<CartState> {
  final cartRepository;

  CartNotifier(this.cartRepository) : super(CartState());

  Future<void> loadCart() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      AppLogger.info('Loading cart...');
      final items = await cartRepository.getCart();
      state = state.copyWith(items: items, isLoading: false);
    } catch (e) {
      AppLogger.error('Error loading cart', e);
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addToCart(CartItemEntity item) async {
    try {
      AppLogger.info('Adding to cart...');
      await cartRepository.addToCart(item);
      await loadCart();
    } catch (e) {
      AppLogger.error('Error adding to cart', e);
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> removeFromCart(int productId) async {
    try {
      AppLogger.info('Removing from cart...');
      await cartRepository.removeFromCart(productId);
      await loadCart();
    } catch (e) {
      AppLogger.error('Error removing from cart', e);
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> updateCartItem(CartItemEntity item) async {
    try {
      AppLogger.info('Updating cart item...');
      await cartRepository.updateCartItem(item);
      await loadCart();
    } catch (e) {
      AppLogger.error('Error updating cart item', e);
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> clearCart() async {
    try {
      AppLogger.info('Clearing cart...');
      await cartRepository.clearCart();
      state = state.copyWith(items: []);
    } catch (e) {
      AppLogger.error('Error clearing cart', e);
      state = state.copyWith(error: e.toString());
    }
  }

  void updateQuantity(int productId, int newQuantity) {
    if (newQuantity <= 0) {
      return;
    }

    final items = state.items;
    final index = items.indexWhere((item) => item.product.id == productId);

    if (index >= 0) {
      final updatedItem = items[index].copyWith(quantity: newQuantity);
      final newItems = [...items];
      newItems[index] = updatedItem;
      state = state.copyWith(items: newItems);
    }
  }

  Future<void> syncCart() async {
    try {
      final items = state.items;
      if (items.isNotEmpty) {
        await cartRepository.saveCart(items);
      }
    } catch (e) {
      AppLogger.error('Error syncing cart', e);
      state = state.copyWith(error: e.toString());
    }
  }
}

final productNotifierProvider =
    StateNotifierProvider<ProductNotifier, ProductState>((ref) {
      final repository = ref.watch(productRepositoryProvider);
      return ProductNotifier(repository);
    });

final cartNotifierProvider = StateNotifierProvider<CartNotifier, CartState>((
  ref,
) {
  final repository = ref.watch(cartRepositoryProvider);
  return CartNotifier(repository);
});

// Filtered products provider
final filteredProductsProvider = Provider<List<ProductEntity>>((ref) {
  final state = ref.watch(productNotifierProvider);
  return state.products;
});

// Cart items provider
final cartItemsProvider = Provider<List<CartItemEntity>>((ref) {
  final state = ref.watch(cartNotifierProvider);
  return state.items;
});

// Cart total provider
final cartTotalProvider = Provider<double>((ref) {
  final state = ref.watch(cartNotifierProvider);
  return state.totalPrice;
});

// Cart item count provider
final cartItemCountProvider = Provider<int>((ref) {
  final state = ref.watch(cartNotifierProvider);
  return state.totalItems;
});
