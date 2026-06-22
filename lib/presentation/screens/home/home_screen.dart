import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../config/theme/app_theme.dart';
import '../../providers/product_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/common/product_card.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/loading_shimmer.dart';
import '../product_detail/product_detail_screen.dart';
import '../cart/cart_screen.dart';
import '../../../domain/entities/cart_entity.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late TextEditingController _searchController;
  bool _isSearching = false;
  String _selectedCategory = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    await ref
        .read(productNotifierProvider.notifier)
        .getProducts(
          category: _selectedCategory.isEmpty ? null : _selectedCategory,
        );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(themeModeProvider);
    final productState = ref.watch(productNotifierProvider);
    final cartItemCount = ref.watch(cartItemCountProvider);
    final isDeviceWide = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDarkMode
            ? AppColors.surfaceDark
            : AppColors.surfaceLight,
        elevation: 0,
        centerTitle: false,
        title: Text(
          'ECommerce',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryLight,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                ref.read(themeModeProvider.notifier).state = !isDarkMode;
              },
            ),
          ),
          // Cart Icon
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartScreen()),
                );
              },
              child: Stack(
                children: [
                  Icon(Icons.shopping_bag_outlined),
                  if (cartItemCount > 0)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: AppColors.errorLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          cartItemCount > 99 ? '99+' : cartItemCount.toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadProducts,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColors.backgroundDark
                        : AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isDarkMode
                          ? AppColors.borderDark
                          : AppColors.borderLight,
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() => _isSearching = value.isNotEmpty);
                      ref
                          .read(productNotifierProvider.notifier)
                          .searchProducts(value);
                    },
                    decoration: InputDecoration(
                      hintText: 'Search products...',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      prefixIcon: Icon(Icons.search),
                      suffixIcon: _isSearching
                          ? GestureDetector(
                              onTap: () {
                                _searchController.clear();
                                setState(() => _isSearching = false);
                                ref
                                    .read(productNotifierProvider.notifier)
                                    .getProducts();
                              },
                              child: Icon(Icons.clear),
                            )
                          : null,
                    ),
                  ),
                ),
              ),
              // Products Grid/List
              if (productState.isLoading)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ShimmerLoadingList(
                    itemCount: 6,
                    isDarkMode: isDarkMode,
                    isGrid: true,
                  ),
                )
              else if (productState.error != null)
                EmptyStateWidget(
                  title: 'Error',
                  subtitle: productState.error ?? 'Something went wrong',
                  icon: Icons.error_outline,
                  onActionPressed: _loadProducts,
                  actionLabel: 'Try Again',
                )
              else if (productState.products.isEmpty)
                EmptyStateWidget(
                  title: 'No Products Found',
                  subtitle: 'Try searching for something else',
                  icon: Icons.search_off_outlined,
                  onActionPressed: () {
                    _searchController.clear();
                    setState(() => _isSearching = false);
                    _loadProducts();
                  },
                  actionLabel: 'Clear Search',
                )
              else
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDeviceWide ? 3 : 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.65,
                    ),
                    itemCount: productState.products.length,
                    itemBuilder: (context, index) {
                      final product = productState.products[index];
                      return ProductCard(
                        product: product,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductDetailScreen(product: product),
                            ),
                          );
                        },
                        onAddToCart: () {
                          final cartItem = CartItemEntity(
                            product: product,
                            quantity: 1,
                          );
                          ref
                              .read(cartNotifierProvider.notifier)
                              .addToCart(cartItem);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Added to cart!'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
