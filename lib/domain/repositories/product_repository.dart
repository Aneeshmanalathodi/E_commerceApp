import '../../domain/entities/product_entity.dart';

abstract class ProductRepository {
  Future<List<ProductEntity>> getProducts({
    String? category,
    String? searchQuery,
  });

  Future<ProductEntity> getProductById(int id);
}
