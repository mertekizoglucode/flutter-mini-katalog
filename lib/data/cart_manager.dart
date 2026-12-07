import '../models/cart_item.dart';
import '../models/product.dart';

class CartManager {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItemCount {
    var total = 0;
    for (final item in _items) {
      total += item.quantity;
    }
    return total;
  }

  double get totalPrice {
    var total = 0.0;
    for (final item in _items) {
      total += item.totalPrice;
    }
    return total;
  }

  int quantityOf(int productId) {
    for (final item in _items) {
      if (item.product.id == productId) {
        return item.quantity;
      }
    }
    return 0;
  }

  void addProduct(Product product) {
    for (final item in _items) {
      if (item.product.id == product.id) {
        item.quantity += 1;
        return;
      }
    }
    _items.add(CartItem(product: product));
  }

  void decreaseProduct(int productId) {
    for (var i = 0; i < _items.length; i++) {
      if (_items[i].product.id == productId) {
        if (_items[i].quantity > 1) {
          _items[i].quantity -= 1;
        } else {
          _items.removeAt(i);
        }
        return;
      }
    }
  }

  void removeProduct(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
  }

  void clear() {
    _items.clear();
  }

  String get formattedTotalPrice {
    final rounded = totalPrice.round();
    final str = rounded.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < str.length; i++) {
      final remaining = str.length - i;
      buffer.write(str[i]);
      if (remaining > 1 && remaining % 3 == 1) {
        buffer.write(',');
      }
    }
    return '\$$buffer';
  }
}
