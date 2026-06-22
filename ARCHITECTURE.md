# E-Commerce App - Architecture Overview

## 🏗️ Clean Architecture Diagram

```
┌─────────────────────────────────────────────────────────┐
│                   PRESENTATION LAYER                     │
│  ┌──────────────────────────────────────────────────┐   │
│  │         UI Screens & Widgets                     │   │
│  │  • HomeScreen (Product Listing)                  │   │
│  │  • ProductDetailScreen                           │   │
│  │  • CartScreen                                    │   │
│  │  • ProductCard, CartItemCard, EmptyState, etc.   │   │
│  └──────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────┐   │
│  │    Riverpod State Management                     │   │
│  │  • ProductNotifier (StateNotifier)               │   │
│  │  • CartNotifier (StateNotifier)                  │   │
│  │  • ThemeProvider                                 │   │
│  └──────────────────────────────────────────────────┘   │
└──────────┬──────────────────────────────────────────────┘
           │
           │ Depends on
           ▼
┌─────────────────────────────────────────────────────────┐
│                    DOMAIN LAYER                         │
│  ┌──────────────────────────────────────────────────┐   │
│  │     Business Entities (Pure Dart)                │   │
│  │  • ProductEntity                                 │   │
│  │  • CartItemEntity                                │   │
│  └──────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────┐   │
│  │    Repository Interfaces (Contracts)             │   │
│  │  • ProductRepository (abstract)                  │   │
│  │  • CartRepository (abstract)                     │   │
│  └──────────────────────────────────────────────────┘   │
└──────────┬──────────────────────────────────────────────┘
           │
           │ Implements
           ▼
┌─────────────────────────────────────────────────────────┐
│                     DATA LAYER                          │
│  ┌──────────────────────────────────────────────────┐   │
│  │  Repository Implementations                      │   │
│  │  • ProductRepositoryImpl                          │   │
│  │  • CartRepositoryImpl                             │   │
│  └──────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────┐   │
│  │       Data Sources                               │   │
│  │  • ProductRemoteDataSource (Dio - API)           │   │
│  │  • CartLocalDataSource (Hive - Local)            │   │
│  └──────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────┐   │
│  │          Models (DTOs)                           │   │
│  │  • ProductModel                                  │   │
│  │  • CartItemModel                                 │   │
│  └──────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────┘
           │
           │ Fetches/Stores
           ▼
┌─────────────────────────────────────────────────────────┐
│              EXTERNAL RESOURCES                         │
│  • FakeStore API (Remote Data)                          │
│  • Hive Database (Local Storage)                        │
└─────────────────────────────────────────────────────────┘
```

## 📊 Data Flow Diagram

```
User Action (Tap Add to Cart)
    ↓
Presentation Layer (HomeScreen)
    ↓
Riverpod Provider (cartNotifierProvider)
    ↓
CartNotifier (StateNotifier)
    ↓
CartRepository (Interface)
    ↓
CartRepositoryImpl (Implementation)
    ↓
CartLocalDataSource
    ↓
Hive Box (Local Storage)
    ↓
State Updated
    ↓
UI Rebuilds (ConsumerWidget)
```

## 🔄 Search/Filter Flow

```
User Types in SearchBox
    ↓
TextChanged Event
    ↓
ProductNotifier.searchProducts(query)
    ↓
ProductRemoteDataSource.getProducts(searchQuery: query)
    ↓
Dio HTTP Call to API
    ↓
Response JSON → ProductModel
    ↓
Convert to ProductEntity
    ↓
Update ProductState
    ↓
UI Rebuilds with Filtered Results
```

## 🛒 Cart Persistence Flow

```
App Launch
    ↓
Hive.openBox('ecommerce_box')
    ↓
CartNotifier.loadCart()
    ↓
CartLocalDataSource.getCart()
    ↓
Parse JSON String from Hive
    ↓
Return CartItemEntity List
    ↓
Update CartState
    ↓
Display Cart Items
    ↓
[User adds/removes items]
    ↓
Save to Hive (JSON string)
```

## 🎨 Theme Toggle Flow

```
User Taps Theme Button
    ↓
themeModeProvider.state = !isDarkMode
    ↓
All ConsumerWidgets watch themeModeProvider
    ↓
Theme changes globally
    ↓
MaterialApp watches themeMode
    ↓
App rebuilds with new theme (light/dark)
```

## 📱 Responsive Layout Logic

```
MediaQuery.of(context).size.width
    ↓
if (width > 600px)  → 3-column grid (tablet)
else                → 2-column grid (mobile)
    ↓
GridView.builder with adaptive childAspectRatio
```

## ✅ Error Handling Flow

```
API Call / Local Operation
    ↓
Exception Thrown
    ↓
Catch Specific Exception Type
    ↓
Convert to Failure/Exception
    ↓
Log Error with AppLogger
    ↓
Update State with error message
    ↓
Show SnackBar or Error UI
```

## 🧪 Test Architecture

```
Unit Tests
    ↓
├── Repository Tests
│   └── Mock DataSource → Test Repository Logic
│
└── Provider Tests
    └── Mock Repository → Test StateNotifier Logic
    
Uses: Mockito for mocking dependencies
```

## 📦 Dependency Injection

```
ProviderScope (main.dart)
    ↓
Repository Providers (repository_providers.dart)
    ↓
├── dioProvider (HTTP client)
├── hiveBoxProvider (Local storage)
├── productRemoteDataSourceProvider
├── cartLocalDataSourceProvider
├── productRepositoryProvider
└── cartRepositoryProvider
    ↓
StateNotifier Providers
    ↓
UI Widgets (watch providers)
```

## 🔐 Validation Flow

```
User Input
    ↓
Validators.validateQuantity() [etc.]
    ↓
if (validation fails) → Show error message
else → Proceed with action
```

## 📊 File Organization by Responsibility

```
Core Responsibilities:
├── Constants → app_constants.dart
├── Validation → validators.dart
├── Utilities → extensions.dart, logger.dart
└── Error Handling → exceptions.dart, failures.dart

Business Logic:
├── Entities → domain/entities/
├── Use Cases → (could be added)
└── Business Rules → Validators

Data Access:
├── DTOs → data/models/
├── API Calls → data/datasources/remote/
├── Local Storage → data/datasources/local/
└── Repository Impl → data/repositories/

State & UI:
├── State Management → presentation/providers/
├── Screens → presentation/screens/
├── Components → presentation/widgets/
└── Theme → config/theme/

Testing:
├── Mocked Repositories → test/repositories/
├── Mocked Providers → test/providers/
└── Test Utilities → (fixtures, mocks)
```

## 🚀 Performance Optimizations

```
1. Lazy Loading
   └── Products loaded on demand

2. Stateless Widgets
   └── ConsumerWidget watches only needed providers

3. Image Caching
   └── Flutter's Image.network handles caching

4. List Optimization
   └── GridView/ListView with efficient rendering

5. State Efficiency
   └── Only rebuild widgets that watch changed providers

6. API Debouncing
   └── Search debounced to prevent excessive calls

7. Local Persistence
   └── Cart stored locally to reduce API calls
```

## 🎯 Widget Tree Structure

```
MyApp (ConsumerWidget - watches theme)
    └── MaterialApp
        └── HomeScreen (ConsumerStatefulWidget)
            ├── AppBar (watches theme, cart count)
            ├── SearchBar (TextField - triggers search)
            ├── RefreshIndicator
            └── GridView
                └── ProductCard (ConsumerWidget)
                    ├── Image
                    ├── Title
                    ├── Price
                    ├── Rating Badge
                    └── Add to Cart Button
```

---

**This architecture ensures:**
- ✅ Separation of concerns
- ✅ Testability
- ✅ Scalability
- ✅ Maintainability
- ✅ Reusability
- ✅ Clean code principles
