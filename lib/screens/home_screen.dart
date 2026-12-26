import 'package:flutter/material.dart';
import '../cart.dart';
import '../models.dart';
import '../repositories.dart';
import '../widgets/app_colors.dart';
import '../widgets/category_chips.dart';
import '../widgets/product_card.dart';
import '../widgets/search_box.dart';
import 'checkout_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppUser user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GiftRepository _gifts = GiftRepository();
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = const [
    'الكل',
    'باقات ورد',
    'دباديب',
    'تغليف مناسبات',
    'بوكسات هدايا',
  ];
  String _selectedCategory = 'الكل';
  String _searchText = '';
  final Cart _cart = Cart();

  List<GiftProduct> _products = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final products = await _gifts.getAll();
    if (!mounted) return;
    setState(() {
      _products = products;
      _cart.sync(products);
      _loading = false;
    });
  }

  List<GiftProduct> get _filteredProducts {
    return _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'الكل' || product.category == _selectedCategory;
      final query = _searchText.trim();
      final matchesSearch =
          query.isEmpty ||
          product.title.contains(query) ||
          product.description.contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _addToCart(GiftProduct product) {
    setState(() {
      _cart.add(product);
    });
    _showMessage('تمت إضافة "${product.title}" إلى السلة');
  }

  void _removeOneFromCart(GiftProduct product) {
    final id = product.id;
    if (id == null) return;
    final wasLast = _cart.quantityOf(id) <= 1;
    setState(() {
      _cart.decrement(id);
    });
    _showMessage(
      wasLast
          ? 'تمت إزالة "${product.title}" من السلة'
          : 'تم تقليل كمية "${product.title}"',
    );
  }

  void _openCheckout() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutScreen(
          cart: _cart,
          onOrderCompleted: () {
            setState(() => _cart.clear());
          },
        ),
      ),
    );
  }

  void _showAll() {
    _searchController.clear();
    setState(() {
      _searchText = '';
      _selectedCategory = 'الكل';
    });
  }

  void _logout() {
    setState(() => _cart.clear());
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _showGiftDialog({GiftProduct? product}) async {
    final item = await showProductDialog(
      context,
      categories: _categories.sublist(1),
      product: product,
    );
    if (item == null) return;
    if (product == null) {
      await _gifts.add(item);
    } else {
      await _gifts.update(item);
    }

    await _loadProducts();
    if (!mounted) return;
    _showMessage(product == null ? 'تمت إضافة المنتج' : 'تم تعديل المنتج');
  }

  Future<void> _confirmDelete(GiftProduct product) async {
    final ok = await showDeleteDialog(context, product);

    if (ok != true) return;

    await _gifts.delete(product.id!);
    _cart.remove(product.id!);
    await _loadProducts();
    if (!mounted) return;
    _showMessage('تم حذف المنتج');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredProducts;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: backgroundBeige,
        floatingActionButton: widget.user.canManageProducts
            ? FloatingActionButton.extended(
                onPressed: () => _showGiftDialog(),
                backgroundColor: primaryMauve,
                foregroundColor: Colors.white,
                icon: const Icon(Icons.add),
                label: const Text('إضافة منتج'),
              )
            : null,
        body: SafeArea(
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(color: primaryMauve),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                  children: [
                    HomeHeader(
                      cartCount: _cart.count,
                      onLogout: _logout,
                      onCart: _openCheckout,
                      onOrders: widget.user.canManageProducts
                          ? () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const OrdersScreen()),
                              )
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TopBanner(
                      isAdmin: widget.user.canManageProducts,
                      onShop: _showAll,
                    ),
                    const SizedBox(height: 14),
                    SearchBox(
                      controller: _searchController,
                      onChanged: (v) => setState(() => _searchText = v),
                      onClear: () {
                        _searchController.clear();
                        setState(() => _searchText = '');
                      },
                    ),
                    const SizedBox(height: 14),
                    CategoryChips(
                      categories: _categories,
                      selectedCategory: _selectedCategory,
                      onSelected: (c) => setState(() => _selectedCategory = c),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'المنتجات',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: coffeeDark,
                          ),
                        ),
                        Text(
                          '${items.length} منتجات',
                          style: const TextStyle(color: coffeeMuted),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    if (items.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 48),
                        child: Center(
                          child: Text(
                            'لا توجد عناصر مطابقة للبحث أو الفئة المختارة',
                            style: TextStyle(color: coffeeMuted),
                          ),
                        ),
                      )
                    else
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: items.length,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 240,
                              mainAxisExtent: 270,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemBuilder: (context, i) {
                          final product = items[i];
                          final qty = product.id == null
                              ? 0
                              : _cart.quantityOf(product.id!);
                          return ProductCard(
                            product: product,
                            imageIndex: _products
                                .where((p) => p.category == product.category)
                                .toList()
                                .indexWhere((p) => p.id == product.id),
                            quantity: qty,
                            canManage: widget.user.canManageProducts,
                            onAdd: () => _addToCart(product),
                            onRemove: () => _removeOneFromCart(product),
                            onEdit: () => _showGiftDialog(product: product),
                            onDelete: () => _confirmDelete(product),
                          );
                        },
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}