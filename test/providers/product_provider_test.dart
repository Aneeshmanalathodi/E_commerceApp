import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecommerceapp/domain/repositories/product_repository.dart';
import 'package:ecommerceapp/domain/entities/product_entity.dart';
import 'package:ecommerceapp/presentation/providers/product_provider.dart';
import 'package:ecommerceapp/presentation/providers/repository_providers.dart';

class MockProductRepository extends Mock implements ProductRepository {}

void main() {
  late ProviderContainer container;
  late MockProductRepository mockProductRepository;

  setUp(() {
    mockProductRepository = MockProductRepository();
    container = ProviderContainer(
      overrides: [
        productRepositoryProvider.overrideWithValue(mockProductRepository),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('ProductNotifier Tests', () {
    test('initial state should be ProductState with empty products', () {
      // Arrange
      final state = container.read(productNotifierProvider);

      // Assert
      expect(state.products.length, 0);
      expect(state.isLoading, false);
      expect(state.error, null);
      expect(state.searchQuery, '');
    });

    test('getProducts should update state with products', () async {
      // Arrange
      final mockProducts = [
        ProductEntity(
          id: 1,
          title: 'Test Product 1',
          price: 99.99,
          description: 'A test product',
          category: 'electronics',
          rating: 4.5,
          ratingCount: 100,
          image: 'https://example.com/image.jpg',
        ),
        ProductEntity(
          id: 2,
          title: 'Test Product 2',
          price: 49.99,
          description: 'Another test product',
          category: 'books',
          rating: 4.0,
          ratingCount: 50,
          image: 'https://example.com/image2.jpg',
        ),
      ];

      when(mockProductRepository.getProducts())
          .thenAnswer((_) async => mockProducts);

      // Act
      final notifier = container.read(productNotifierProvider.notifier);
      await notifier.getProducts();

      // Assert
      final state = container.read(productNotifierProvider);
      expect(state.products.length, 2);
      expect(state.products[0].title, 'Test Product 1');
      expect(state.isLoading, false);
      expect(state.error, null);

      verify(mockProductRepository.getProducts()).called(1);
    });

    test('getProducts should set error when repository throws', () async {
      // Arrange
      when(mockProductRepository.getProducts())
          .thenThrow(Exception('Failed to fetch products'));

      // Act
      final notifier = container.read(productNotifierProvider.notifier);
      await notifier.getProducts();

      // Assert
      final state = container.read(productNotifierProvider);
      expect(state.products.length, 0);
      expect(state.isLoading, false);
      expect(state.error, isNotNull);

      verify(mockProductRepository.getProducts()).called(1);
    });

    test('searchProducts should filter products by query', () async {
      // Arrange
      final mockProducts = [
        ProductEntity(
          id: 1,
          title: 'iPhone 13',
          price: 999.99,
          description: 'A smartphone',
          category: 'electronics',
          rating: 4.5,
          ratingCount: 100,
          image: 'https://example.com/image.jpg',
        ),
      ];

      when(mockProductRepository.getProducts(searchQuery: 'iPhone'))
          .thenAnswer((_) async => mockProducts);

      // Act
      final notifier = container.read(productNotifierProvider.notifier);
      await notifier.searchProducts('iPhone');

      // Assert
      final state = container.read(productNotifierProvider);
      expect(state.products.length, 1);
      expect(state.products[0].title, 'iPhone 13');
      expect(state.searchQuery, 'iPhone');

      verify(mockProductRepository.getProducts(searchQuery: 'iPhone'))
          .called(1);
    });

    test('filterByCategory should filter products by category', () async {
      // Arrange
      final mockProducts = [
        ProductEntity(
          id: 1,
          title: 'Test Product',
          price: 99.99,
          description: 'A test product',
          category: 'electronics',
          rating: 4.5,
          ratingCount: 100,
          image: 'https://example.com/image.jpg',
        ),
      ];

      when(mockProductRepository.getProducts(category: 'electronics'))
          .thenAnswer((_) async => mockProducts);

      // Act
      final notifier = container.read(productNotifierProvider.notifier);
      await notifier.filterByCategory('electronics');

      // Assert
      final state = container.read(productNotifierProvider);
      expect(state.products.length, 1);
      expect(state.selectedCategory, 'electronics');

      verify(mockProductRepository.getProducts(category: 'electronics'))
          .called(1);
    });

    test('clearFilters should reset state', () async {
      // Arrange
      final notifier = container.read(productNotifierProvider.notifier);
      await notifier.searchProducts('test');

      // Act
      notifier.clearFilters();

      // Assert
      final state = container.read(productNotifierProvider);
      expect(state.products.length, 0);
      expect(state.searchQuery, '');
      expect(state.selectedCategory, null);
    });
  });

  group('Cart Provider Tests', () {
    test('cart initial state should be empty', () {
      // Assert
      final cartState = container.read(cartNotifierProvider);
      expect(cartState.items.length, 0);
      expect(cartState.isLoading, false);
      expect(cartState.error, null);
    });

    test('cartTotalProvider should return total price', () {
      // The actual computation depends on cart items
      final cartTotal = container.read(cartTotalProvider);
      expect(cartTotal, 0.0); // Empty cart
    });

    test('cartItemCountProvider should return total items count', () {
      // The actual computation depends on cart items
      final itemCount = container.read(cartItemCountProvider);
      expect(itemCount, 0); // Empty cart
    });
  });
}
