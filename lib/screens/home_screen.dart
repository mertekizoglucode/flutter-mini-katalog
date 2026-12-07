import 'package:flutter/material.dart';
import '../data/cart_manager.dart';
import '../models/product.dart';
import '../routes.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_badge_button.dart';

class HomeScreen extends StatefulWidget {
  final List<Product> products;
  final bool isLoading;
  final String? errorMessage;
  final CartManager cartManager;
  final VoidCallback onRetry;

  const HomeScreen({
    super.key,
    required this.products,
    required this.isLoading,
    required this.errorMessage,
    required this.cartManager,
    required this.onRetry,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<String> _categories = [
    'Tümü',
    'iPhone',
    'Mac',
    'iPad',
    'Giyilebilir',
    'Ses & Ev',
  ];

  Future<void> _navigateAndRefresh(String routeName, {Object? arguments}) async {
    await Navigator.pushNamed(context, routeName, arguments: arguments);
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final featuredProducts = widget.products.take(6).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.accentSoftColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.storefront_outlined,
                color: AppTheme.accentColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text('Mini Katalog'),
          ],
        ),
        actions: [
          CartBadgeButton(
            itemCount: widget.cartManager.totalItemCount,
            onPressed: () => _navigateAndRefresh(AppRoutes.cart),
          ),
        ],
      ),
      body: _buildBody(featuredProducts),
    );
  }

  Widget _buildBody(List<Product> featuredProducts) {
    if (widget.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (widget.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
              const SizedBox(height: 12),
              Text(
                widget.errorMessage!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: widget.onRetry,
                child: const Text('Tekrar Dene'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        InkWell(
          onTap: () => _navigateAndRefresh(AppRoutes.products),
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.borderColor),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: AppTheme.mutedTextColor, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Ürün veya kategori ara...',
                    style: TextStyle(
                      color: AppTheme.mutedTextColor,
                      fontSize: 14,
                    ),
                  ),
                ),
                Icon(Icons.tune, color: AppTheme.accentColor, size: 18),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.borderColor),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/images/banner.png',
            width: double.infinity,
            fit: BoxFit.fitWidth,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 150,
                color: AppTheme.primaryColor,
                padding: const EdgeInsets.all(20),
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Mini Katalog\nYeni Nesil Teknoloji Ürünleri',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.accentColor, AppTheme.accentDarkColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Teknoloji Kataloğu',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Toplam ${widget.products.length} seçkin ürünü inceleyin.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppTheme.accentDarkColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                ),
                onPressed: () => _navigateAndRefresh(AppRoutes.products),
                icon: const Icon(Icons.grid_view_rounded, size: 17),
                label: const Text('Katalog'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        const Text(
          'Kategoriler',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isAll = index == 0;
              return ActionChip(
                label: Text(
                  category,
                  style: TextStyle(
                    color: isAll
                        ? AppTheme.accentDarkColor
                        : AppTheme.primaryColor,
                    fontWeight: isAll ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                backgroundColor:
                    isAll ? AppTheme.accentSoftColor : AppTheme.surfaceColor,
                side: BorderSide(
                  color: isAll ? AppTheme.accentColor : AppTheme.borderColor,
                ),
                onPressed: () => _navigateAndRefresh(
                  AppRoutes.products,
                  arguments: category,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),

        Row(
          children: [
            const Expanded(
              child: Text(
                'Öne Çıkan Ürünler',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            TextButton(
              onPressed: () => _navigateAndRefresh(AppRoutes.products),
              child: const Text('Tümünü Gör'),
            ),
          ],
        ),
        const SizedBox(height: 8),

        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: featuredProducts.length,
          itemBuilder: (context, index) {
            final product = featuredProducts[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  leading: Container(
                    width: 58,
                    height: 58,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceAltColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset(
                      product.assetImagePath,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const Icon(Icons.devices_other),
                    ),
                  ),
                  title: Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  subtitle: Text(
                    product.tagline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppTheme.mutedTextColor),
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        product.price,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppTheme.accentDarkColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: AppTheme.mutedTextColor,
                      ),
                    ],
                  ),
                  onTap: () => _navigateAndRefresh(
                    AppRoutes.productDetail,
                    arguments: product,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
