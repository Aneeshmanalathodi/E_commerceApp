class AppConstants {
  static const String appName = 'ECommerce';
  static const String appVersion = '1.0.0';

  static const String baseUrl = 'https://fakestoreapi.com/products';
  static const Duration apiTimeout = Duration(seconds: 30);

  static const String hiveBoxName = 'ecommerce_box';
  static const String cartKey = 'cart_items';

  static const int pageSize = 20;

  static const Duration debounceDelay = Duration(milliseconds: 500);
  static const Duration shimmerDuration = Duration(seconds: 2);

  static const String emptyCartMessage = 'Your cart is empty';
  static const String emptySearchMessage = 'No products found';
  static const String errorMessage = 'Something went wrong. Please try again.';
}
