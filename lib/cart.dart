import 'models.dart';

class CartItem {
  GiftProduct product;
  int quantity = 1;
  CartItem(this.product);
  int get total => product.price * quantity;
}

// Encapsulation: محتوى السلة خاص، والتعديل عليه بالدوال فقط
class Cart {
  final Map<int, CartItem> _items = {};

  int get count => _items.values.fold(0, (s, i) => s + i.quantity);
  int get total => _items.values.fold(0, (s, i) => s + i.total);
  String get summary =>
      _items.values.map((i) => '${i.product.title} x${i.quantity}').join('، ');

  List<CartItem> get items => List.unmodifiable(_items.values);

  int quantityOf(int id) => _items[id]?.quantity ?? 0;

  void add(GiftProduct product) {
    final id = product.id;
    if (id == null) return;
    final item = _items[id];
    if (item == null) {
      _items[id] = CartItem(product);
    } else {
      item.quantity++;
    }
  }

  void decrement(int id) {
    final item = _items[id];
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(id);
    }
  }

  void remove(int id) => _items.remove(id);
  void clear() => _items.clear();

  // تحديث السلة بعد تعديل المنتجات
  void sync(List<GiftProduct> products) {
    for (final p in products) {
      _items[p.id]?.product = p;
    }
  }
}