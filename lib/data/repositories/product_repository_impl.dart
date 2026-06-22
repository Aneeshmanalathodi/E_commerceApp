import 'package:ecommerceapp/domain/repositories/product_repository.dart';
import '../datasources/remote/product_remote_datasource.dart';
import '../../domain/entities/product_entity.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../core/utils/logger.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ProductEntity>> getProducts({
    String? category,
    String? searchQuery,
  }) async {
    try {
      AppLogger.info(
        'Getting products - category: $category, search: $searchQuery',
      );

      final models = await remoteDataSource.getProducts(
        category: category,
        searchQuery: searchQuery,
      );

      final entities = models
          .map((model) => ProductEntity(
            id: model.id,
            title: model.title,
            price: model.price,
            description: model.description,
            category: model.category,
            rating: model.ratingValue,
            ratingCount: model.ratingCount,
            image: model.image,
          ))
          .toList();

      return entities;
    } on NetworkException catch (e) {
      AppLogger.error('Network error', e);
      rethrow;
    } on ServerException catch (e) {
      AppLogger.error('Server error', e);
      rethrow;
    } catch (e) {
      AppLogger.error('Unexpected error in getProducts', e);
      throw UnknownFailure(message: 'Failed to fetch products');
    }
  }

  @override
  Future<ProductEntity> getProductById(int id) async {
    try {
      AppLogger.info('Getting product by id: $id');

      final model = await remoteDataSource.getProductById(id);

      return ProductEntity(
        id: model.id,
        title: model.title,
        price: model.price,
        description: model.description,
        category: model.category,
        rating: model.ratingValue,
        ratingCount: model.ratingCount,
        image: model.image,
      );
    } on NetworkException catch (e) {
      AppLogger.error('Network error', e);
      rethrow;
    } on ServerException catch (e) {
      AppLogger.error('Server error', e);
      rethrow;
    } catch (e) {
      AppLogger.error('Unexpected error in getProductById', e);
      throw UnknownFailure(message: 'Failed to fetch product');
    }
  }
}
