import 'package:flutter/material.dart';
import 'data/cart_manager.dart';
import 'data/product_repository.dart';
import 'models/product.dart';
import 'routes.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/product_list_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final ProductRepository _repository = ProductRepository();
  final CartManager _cartManager = CartManager();

  List<Product> _products = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadCatalog();
  }

  Future<void> _loadCatalog() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final loadedProducts = await _repository.loadProducts();
      if (!mounted) return;
      setState(() {
        _products = loadedProducts;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Ürün verileri yüklenirken bir hata oluştu.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => HomeScreen(
              products: _products,
              isLoading: _isLoading,
              errorMessage: _errorMessage,
              cartManager: _cartManager,
              onRetry: _loadCatalog,
            ),
        AppRoutes.products: (context) => ProductListScreen(
              products: _products,
              cartManager: _cartManager,
            ),
        AppRoutes.productDetail: (context) => ProductDetailScreen(
              cartManager: _cartManager,
            ),
        AppRoutes.cart: (context) => CartScreen(
              cartManager: _cartManager,
            ),
      },
    );
  }
}
