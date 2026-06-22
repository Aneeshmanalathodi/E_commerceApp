# ECommerce Flutter Application

A production-ready Flutter e-commerce application built with Clean Architecture, Riverpod state management, and best practices.

## Features

### Core Features
- ✅ **Product Listing** - Fetch products from API with real-time search and filtering
- ✅ **Product Details** - Detailed product information with ratings and descriptions
- ✅ **Shopping Cart** - Add, remove, and manage products in cart
- ✅ **Cart Persistence** - Local storage using Hive for cart persistence
- ✅ **Search Products** - Real-time search functionality
- ✅ **Pull to Refresh** - Refresh product list with pull-to-refresh gesture
- ✅ **Quantity Management** - Increment/Decrement quantity in cart
- ✅ **Empty States** - Beautiful empty state screens
- ✅ **Responsive UI** - Mobile and tablet responsive design
- ✅ **Shimmer Loading** - Professional loading animations
- ✅ **Dark Mode Support** - Full dark mode implementation
- ✅ **Unit Tests** - Repository and Provider tests with Mockito

### Bonus Features
- ✅ Riverpod State Management
- ✅ Clean Architecture Pattern
- ✅ Dark/Light Theme Toggle
- ✅ Material Design 3

## Project Structure

```
lib/
├── config/                    # Configuration files
│   ├── routes/               # Route definitions
│   └── theme/                # App theme and colors
├── core/                      # Core utilities and constants
│   ├── constants/            # App constants
│   ├── error/                # Exceptions and failures
│   └── utils/                # Utilities and extensions
├── data/                      # Data layer
│   ├── datasources/          # API and local data sources
│   │   ├── local/            # Local storage (Hive)
│   │   └── remote/           # API calls (Dio)
│   ├── models/               # Data models
│   └── repositories/         # Repository implementations
├── domain/                    # Domain layer (Business logic)
│   ├── entities/             # Business entities
│   └── repositories/         # Repository interfaces
└── presentation/              # Presentation layer
    ├── providers/            # Riverpod providers
    ├── screens/              # App screens
    ├── widgets/              # Reusable widgets
    └── shared/               # Shared widgets

test/
├── providers/                # Provider tests
└── repositories/             # Repository tests
```

## Architecture

The application follows **Clean Architecture** with three main layers:

### 1. **Presentation Layer**
- Contains UI screens and widgets
- Uses Riverpod for state management
- Stateless widgets for better performance

### 2. **Domain Layer**
- Contains business entities and repository interfaces
- Independent of frameworks
- Defines the business logic contracts

### 3. **Data Layer**
- Contains repositories, data sources, and models
- Implements domain repository interfaces
- Handles API calls and local storage

## State Management (Riverpod)

The app uses **Riverpod** for state management with:
- `ProductNotifier` for product state
- `CartNotifier` for cart state
- `ThemeProvider` for theme state
- Repository providers for dependency injection

## Dependencies

```yaml
# State Management
flutter_riverpod: ^2.6.1
riverpod: ^2.6.1

# HTTP
dio: ^5.6.0

# Local Storage
hive: ^2.2.3
hive_flutter: ^1.1.2

# UI
shimmer: ^3.0.0
google_fonts: ^6.2.1

# Utilities
equatable: ^2.0.5
logger: ^2.4.0
intl: ^0.20.0

# Testing
mockito: ^4.4.4
mocktail: ^1.0.0
```

## Getting Started

### Prerequisites
- Flutter SDK: ^3.10.7
- Dart SDK: included with Flutter

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ecommerceapp
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code** (for Hive and JSON serialization)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Running on Different Platforms

**Android:**
```bash
flutter run -d android
```

**iOS:**
```bash
flutter run -d ios
```

**Web:**
```bash
flutter run -d chrome
```

## API Endpoints

The app uses the **FakeStore API**:
- **Base URL:** `https://fakestoreapi.com`
- **Products:** `GET /products`
- **Product by ID:** `GET /products/{id}`
- **Categories:** `GET /products/categories`

## Features Explanation

### 1. Product Listing
- Fetches products from FakeStore API
- Displays in responsive grid (2-column mobile, 3-column tablet)
- Shows rating badge and price
- Add to cart button on each product

### 2. Search & Filter
- Real-time search with debouncing
- Filter by category
- Search results update instantly
- Clear search functionality

### 3. Cart Management
- Add items with quantity selection
- Update quantity (increment/decrement)
- Remove items from cart
- Cart persistence using Hive
- Calculate totals with tax
- Clear cart functionality

### 4. Pull to Refresh
- Swipe down to refresh product list
- Maintains current search/filter state
- Loading state indicator

### 5. Shimmer Loading
- Professional skeleton loading while fetching data
- Matches the product card layout
- Smooth 2-second animation

### 6. Dark Mode
- Toggle from AppBar
- All components respond to theme
- Persisted preference (can be enhanced)
- Material Design 3 colors

### 7. Responsive Design
- Works on mobile (375px+)
- Optimized for tablets (600px+)
- Flexible layouts with MediaQuery

## Testing

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/repositories/product_repository_test.dart

# Run tests with coverage
flutter test --coverage
```

### Test Coverage

- **Repository Tests:** Tests for ProductRepository with mocked data sources
- **Provider Tests:** Tests for ProductNotifier and CartNotifier
- **MockData:** Uses Mockito for dependency mocking
- **Edge Cases:** Tests for errors, empty states, filtering

## Validation

The app includes comprehensive validation:

### Validators
- Product name validation (min 3 characters)
- Price validation (> 0)
- Quantity validation (1-999)
- Email validation
- Phone number validation
- Search query validation (min 2 characters)

## Error Handling

Comprehensive error handling with custom exceptions:
- `NetworkException` - Network connectivity issues
- `ServerException` - Server errors (4xx, 5xx)
- `CacheException` - Local storage errors
- `ValidationException` - Input validation errors
- `TimeoutException` - Request timeout

## Code Quality

- **Linting:** Using Flutter lints (level 6)
- **Constants:** Centralized in AppConstants
- **Logging:** Structured logging with Logger package
- **Extensions:** Utility extensions for String, Double, List, DateTime
- **Reusable Components:** ProductCard, CartItemCard, EmptyState, ShimmerLoading

## Performance Optimizations

1. **Lazy Loading:** Products loaded on demand
2. **Stateless Widgets:** All widgets are stateless or ConsumerWidget (Riverpod)
3. **Image Caching:** Network images cached by Flutter
4. **List Optimization:** GridView/ListView with proper item keys
5. **Debouncing:** Search debounced to prevent excessive API calls
6. **Local Storage:** Cart persisted locally to reduce API calls

## Future Enhancements

- [ ] User authentication
- [ ] Order history
- [ ] Wishlist functionality
- [ ] Product reviews and ratings submission
- [ ] Payment integration
- [ ] Push notifications
- [ ] Advanced filtering options
- [ ] Product recommendations
- [ ] Multi-language support
- [ ] Analytics integration

## Troubleshooting

### Common Issues

1. **Hive box already open error**
   - Solution: Restart the app

2. **API timeout**
   - Check internet connection
   - The API timeout is set to 30 seconds in AppConstants

3. **Shimmer not showing**
   - Ensure shimmer package is installed: `flutter pub get`

4. **Dark mode not working**
   - Ensure theme provider is properly watched in ConsumerWidget

## Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions, please create an issue on GitHub.

## Acknowledgments

- FakeStore API for providing test data
- Flutter and Dart communities
- Riverpod for state management
- Hive for local storage

---

**Version:** 1.0.0  
**Last Updated:** 2024  
**Author:** Development Team
