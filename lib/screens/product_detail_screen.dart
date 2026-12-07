import 'package:flutter/material.dart';
import '../data/cart_manager.dart';
import '../models/product.dart';
import '../routes.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_badge_button.dart';

class ProductDetailScreen extends StatefulWidget {
  final CartManager cartManager;

  const ProductDetailScreen({
    super.key,
    required this.cartManager,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Future<void> _openCart() async {
    await Navigator.pushNamed(context, AppRoutes.cart);
    if (mounted) {
      setState(() {});
    }
  }

  void _addToCart(Product product) {
    setState(() {
      widget.cartManager.addProduct(product);
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} sepete eklendi.'),
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: 'Sepete Git',
            onPressed: _openCart,
          ),
        ),
      );
  }

  String _formatSpecKey(String key) {
    if (key.isEmpty) return key;
    final spaced = key.replaceAll('_', ' ');
    return spaced[0].toUpperCase() + spaced.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is! Product) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ürün Detayı')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Ürün bilgisi bulunamadı.'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Geri Dön'),
              ),
            ],
          ),
        ),
      );
    }

    final product = args;
    final inCartCount = widget.cartManager.quantityOf(product.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          CartBadgeButton(
            itemCount: widget.cartManager.totalItemCount,
            onPressed: _openCart,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 245,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.surfaceAltColor,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Image.asset(
                product.assetImagePath,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Icon(
                  Icons.devices_other,
                  size: 72,
                  color: AppTheme.mutedTextColor,
                ),
              ),
            ),
            const SizedBox(height: 18),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppTheme.accentSoftColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    product.category,
                    style: const TextStyle(
                      color: AppTheme.accentDarkColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  product.price,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.accentDarkColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            Text(
              product.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              product.tagline,
              style: const TextStyle(
                fontSize: 15,
                color: AppTheme.mutedTextColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 18),

            if (product.specs.isNotEmpty) ...[
              const Text(
                'Teknik Özellikler',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, constraints) {
                  final tileWidth = (constraints.maxWidth - 10) / 2;
                  return Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: product.specs.entries.map((entry) {
                      return Container(
                        width: tileWidth,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.borderColor),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _formatSpecKey(entry.key),
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: AppTheme.mutedTextColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              entry.value,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              const SizedBox(height: 18),
            ],

            const Text(
              'Ürün Açıklaması',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  product.description,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.55,
                    color: Color(0xFF44403C),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: const BoxDecoration(
            color: AppTheme.surfaceColor,
            border: Border(top: BorderSide(color: AppTheme.borderColor)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.price,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    Text(
                      inCartCount > 0
                          ? 'Sepette $inCartCount adet var'
                          : 'Stokta mevcut',
                      style: TextStyle(
                        fontSize: 12,
                        color: inCartCount > 0
                            ? AppTheme.accentDarkColor
                            : AppTheme.mutedTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _addToCart(product),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Sepete Ekle'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
