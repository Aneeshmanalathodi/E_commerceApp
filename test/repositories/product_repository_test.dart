import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:ecommerceapp/data/datasources/remote/product_remote_datasource.dart';
import 'package:ecommerceapp/data/models/product/product_model.dart';
import 'package:ecommerceapp/data/repositories/product_repository_impl.dart';
import 'package:ecommerceapp/domain/repositories/product_repository.dart';

class MockProductRemoteDataSource extends Mock
    implements ProductRemoteDataSource {}

void main() {
  late ProductRepository productRepository;
  late MockProductRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockProductRemoteDataSource();
    productRepository = ProductRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
    );
  });

  group('ProductRepository Tests', () {
    group('getProducts', () {
      test('should return list of ProductEntity when successful', () async {
        // Arrange
        final mockProducts = [
          ProductModel(
            id: 1,
            title: 'Test Product 1',
            price: 99.99,
            description: 'A test product',
            category: 'electronics',
            image: 'https://example.com/image.jpg',
            rating: {'rate': 4.5, 'count': 100},
          ),
          ProductModel(
            id: 2,
            title: 'Test Product 2',
            price: 49.99,
            description: 'Another test product',
            category: 'books',
            image: 'https://example.com/image2.jpg',
            rating: {'rate': 4.0, 'count': 50},
          ),
        ];

        when(mockRemoteDataSource.getProducts())
            .thenAnswer((_) async => mockProducts);

        // Act
        final result = await productRepository.getProducts();

        // Assert
        expect(result.length, 2);
        expect(result[0].id, 1);
        expect(result[0].title, 'Test Product 1');
        expect(result[0].price, 99.99);
        expect(result[1].id, 2);
        expect(result[1].title, 'Test Product 2');

        verify(mockRemoteDataSource.getProducts()).called(1);
      });

      test('should return filtered products when search query is provided',
          () async {
        // Arrange
        final mockProducts = [
          ProductModel(
            id: 1,
            title: 'iPhone 13',
            price: 999.99,
            description: 'A smartphone',
            category: 'electronics',
            image: 'https://example.com/image.jpg',
            rating: {'rate': 4.5, 'count': 100},
          ),
          ProductModel(
            id: 2,
            title: 'Samsung Galaxy',
            price: 799.99,
            description: 'Another smartphone',
            category: 'electronics',
            image: 'https://example.com/image2.jpg',
            rating: {'rate': 4.0, 'count': 50},
          ),
        ];

        when(mockRemoteDataSource.getProducts(searchQuery: 'iPhone'))
            .thenAnswer((_) async => [mockProducts[0]]);

        // Act
        final result = await productRepository.getProducts(
          searchQuery: 'iPhone',
        );

        // Assert
        expect(result.length, 1);
        expect(result[0].title, 'iPhone 13');

        verify(mockRemoteDataSource.getProducts(searchQuery: 'iPhone'))
            .called(1);
      });

      test('should return products filtered by category', () async {
        // Arrange
        final mockProducts = [
          ProductModel(
            id: 1,
            title: 'Test Product',
            price: 99.99,
            description: 'A test product',
            category: 'electronics',
            image: 'https://example.com/image.jpg',
            rating: {'rate': 4.5, 'count': 100},
          ),
        ];

        when(mockRemoteDataSource.getProducts(category: 'electronics'))
            .thenAnswer((_) async => mockProducts);

        // Act
        final result = await productRepository.getProducts(
          category: 'electronics',
        );

        // Assert
        expect(result.length, 1);
        expect(result[0].category, 'electronics');

        verify(mockRemoteDataSource.getProducts(category: 'electronics'))
            .called(1);
      });
    });

    group('getProductById', () {
      test('should return ProductEntity when product exists', () async {
        // Arrange
        final mockProduct = ProductModel(
          id: 1,
          title: 'Test Product',
          price: 99.99,
          description: 'A test product',
          category: 'electronics',
          image: 'https://example.com/image.jpg',
          rating: {'rate': 4.5, 'count': 100},
        );

        when(mockRemoteDataSource.getProductById(1))
            .thenAnswer((_) async => mockProduct);

        // Act
        final result = await productRepository.getProductById(1);

        // Assert
        expect(result.id, 1);
        expect(result.title, 'Test Product');
        expect(result.price, 99.99);
        expect(result.rating, 4.5);
        expect(result.ratingCount, 100);

        verify(mockRemoteDataSource.getProductById(1)).called(1);
      });

      test('should throw exception when product not found', () async {
        // Arrange
        when(mockRemoteDataSource.getProductById(999))
            .thenThrow(Exception('Product not found'));

        // Act & Assert
        expect(
          () => productRepository.getProductById(999),
          throwsA(isA<Exception>()),
        );

        verify(mockRemoteDataSource.getProductById(999)).called(1);
      });
    });
  });
}
