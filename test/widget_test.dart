import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/data/cart_manager.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  test('Product.fromJson ve toJson donusumu dogru calisir', () {
    final json = <String, dynamic>{
      'id': 1,
      'name': 'iPhone 15 Pro',
      'tagline': 'Titanium. So strong.',
      'description': 'Test aciklama',
      'price': r'$999',
      'currency': 'USD',
      'image': 'https://wantapi.com/assets/images/iphone.png',
      'specs': {'chip': 'A17 Pro', 'material': 'Titanium'},
    };

    final product = Product.fromJson(json);

    expect(product.id, 1);
    expect(product.name, 'iPhone 15 Pro');
    expect(product.numericPrice, 999.0);
    expect(product.assetImagePath, 'assets/images/iphone.png');
    expect(product.category, 'iPhone');
    expect(product.toJson()['name'], 'iPhone 15 Pro');
    expect(product.specs['chip'], 'A17 Pro');
  });

  test('CartManager urun ekleme, azaltma ve toplam hesaplama', () {
    final cart = CartManager();
    const product = Product(
      id: 1,
      name: 'iPhone 15 Pro',
      tagline: 'Titanium',
      description: 'Desc',
      price: r'$1,200',
      currency: 'USD',
      image: 'https://wantapi.com/assets/images/iphone.png',
      specs: {},
    );

    cart.addProduct(product);
    cart.addProduct(product);
    expect(cart.totalItemCount, 2);
    expect(cart.formattedTotalPrice, r'$2,400');

    cart.decreaseProduct(1);
    expect(cart.totalItemCount, 1);
    expect(cart.formattedTotalPrice, r'$1,200');

    cart.clear();
    expect(cart.totalItemCount, 0);
  });

  testWidgets('Mini Katalog ana akis: Ana Sayfa -> Katalog -> Detay -> Sepet',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MiniKatalogApp());
    await tester.pumpAndSettle();

    expect(find.text('Mini Katalog'), findsOneWidget);
    expect(find.text('Teknoloji Kataloğu'), findsOneWidget);
    expect(find.text('iPhone 15 Pro'), findsOneWidget);

    await tester.tap(find.text('Katalog'));
    await tester.pumpAndSettle();
    expect(find.text('Ürün Kataloğu'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'MacBook Pro 16');
    await tester.pumpAndSettle();
    expect(find.text('MacBook Pro 16"'), findsOneWidget);

    await tester.tap(find.text('MacBook Pro 16"'));
    await tester.pumpAndSettle();
    expect(find.text('Ürün Açıklaması'), findsOneWidget);
    expect(find.text('Sepete Ekle'), findsOneWidget);

    await tester.tap(find.text('Sepete Ekle'));
    await tester.pumpAndSettle();
    expect(find.text('Sepette 1 adet var'), findsOneWidget);

    await tester.tap(find.byTooltip('Sepetim'));
    await tester.pumpAndSettle();
    expect(find.text('Sepetim'), findsOneWidget);
    expect(find.text('MacBook Pro 16"'), findsOneWidget);
    expect(find.text('Siparişi Tamamla (Simülasyon)'), findsOneWidget);
  });
}
