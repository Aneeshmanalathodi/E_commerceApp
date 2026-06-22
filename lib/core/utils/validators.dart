class Validators {
  static String? validateProductName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Product name is required';
    }
    if (value.length < 3) {
      return 'Product name must be at least 3 characters';
    }
    return null;
  }

  static String? validatePrice(double? value) {
    if (value == null || value <= 0) {
      return 'Price must be greater than 0';
    }
    return null;
  }

  static String? validateQuantity(int? value) {
    if (value == null || value <= 0) {
      return 'Quantity must be at least 1';
    }
    if (value > 999) {
      return 'Quantity cannot exceed 999';
    }
    return null;
  }

  static String? validateSearchQuery(String? value) {
    if (value != null && value.isEmpty) {
      return null;
    }
    if (value != null && value.length < 2) {
      return 'Search query must be at least 2 characters';
    }
    return null;
  }

  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  static bool isValidPhoneNumber(String phone) {
    final phoneRegex = RegExp(r'^[0-9]{10,15}$');
    return phoneRegex.hasMatch(phone.replaceAll(RegExp(r'[^\d]'), ''));
  }
}
