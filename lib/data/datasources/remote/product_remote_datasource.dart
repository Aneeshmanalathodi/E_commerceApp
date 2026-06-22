import 'package:dio/dio.dart';
import '../../models/product/product_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/utils/logger.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts({
    String? category,
    String? searchQuery,
  });

  Future<List<ProductModel>> getCategories();
  Future<ProductModel> getProductById(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ProductModel>> getProducts({
    String? category,
    String? searchQuery,
  }) async {
    try {
      AppLogger.info(
        'Fetching products - category: $category, search: $searchQuery',
      );

      String url = AppConstants.baseUrl;

      if (category != null && category.isNotEmpty) {
        url = '${AppConstants.baseUrl}?category=$category';
      }

      final response = await dio.get(
        url,
        options: Options(
          sendTimeout: AppConstants.apiTimeout,
          receiveTimeout: AppConstants.apiTimeout,
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        var products = data
            .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
            .toList();

        if (searchQuery != null && searchQuery.isNotEmpty) {
          products = products
              .where(
                (p) =>
                    p.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
                    p.description.toLowerCase().contains(
                      searchQuery.toLowerCase(),
                    ),
              )
              .toList();
        }

        AppLogger.info('Successfully fetched ${products.length} products');
        return products;
      } else {
        throw ServerException(
          message: 'Failed to fetch products',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.error('Dio error while fetching products', e);
      throw NetworkException(
        message: _getDioErrorMessage(e),
        originalException: e,
      );
    } catch (e) {
      AppLogger.error('Unexpected error while fetching products', e);
      throw ServerException(message: 'Failed to fetch products: $e');
    }
  }

  @override
  Future<List<ProductModel>> getCategories() async {
    try {
      AppLogger.info('Fetching product categories');

      final response = await dio.get(
        '${AppConstants.baseUrl}?limit=1',
        options: Options(
          sendTimeout: AppConstants.apiTimeout,
          receiveTimeout: AppConstants.apiTimeout,
        ),
      );

      if (response.statusCode == 200) {
        return [];
      } else {
        throw ServerException(
          message: 'Failed to fetch categories',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.error('Dio error while fetching categories', e);
      throw NetworkException(
        message: _getDioErrorMessage(e),
        originalException: e,
      );
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      AppLogger.info('Fetching product with id: $id');

      final response = await dio.get(
        '${AppConstants.baseUrl}/$id',
        options: Options(
          sendTimeout: AppConstants.apiTimeout,
          receiveTimeout: AppConstants.apiTimeout,
        ),
      );

      if (response.statusCode == 200) {
        final product = ProductModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        AppLogger.info('Successfully fetched product: ${product.title}');
        return product;
      } else {
        throw ServerException(
          message: 'Product not found',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      AppLogger.error('Dio error while fetching product by id', e);
      throw NetworkException(
        message: _getDioErrorMessage(e),
        originalException: e,
      );
    }
  }

  String _getDioErrorMessage(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please check your internet.';
      case DioExceptionType.sendTimeout:
        return 'Send timeout. Please try again.';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout. Please try again.';
      case DioExceptionType.badResponse:
        return 'Server error: ${error.response?.statusCode}';
      case DioExceptionType.cancel:
        return 'Request cancelled';
      case DioExceptionType.unknown:
        return 'Network error. Please check your connection.';
      default:
        return 'Failed to connect to server';
    }
  }
}
