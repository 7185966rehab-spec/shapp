import 'package:flutter/material.dart';
import '../cart.dart';
import '../models.dart';
import '../repositories.dart';
import '../widgets/app_colors.dart';
import '../widgets/app_text_field.dart';
import '../widgets/category_chips.dart';
import '../widgets/product_card.dart';

class CheckoutScreen extends StatefulWidget {
  final Cart cart;
  final VoidCallback onOrderCompleted;

  const CheckoutScreen({
    super.key,
    required this.cart,
    required this.onOrderCompleted,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final OrderRepository _orders = OrderRepository();
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submitOrder() async {
    final total = widget.cart.total; // نحفظه قبل تفريغ السلة
    if (total <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('السلة فارغة، أضيفي هدية أولاً')),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    // الملاحظات تتحفظ مع العنوان
    final notes = _notesController.text.trim();
    final address = _addressController.text.trim();

    final int response = await _orders.add(
      GiftOrder(
        customerName: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        address: notes.isEmpty ? address : '$address | ملاحظات: $notes',
        items: widget.cart.summary,
        totalPrice: total,
      ),
    );

    if (!mounted) return;

    if (response > 0) {
      widget.onOrderCompleted();

      await showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: backgroundBeige,
          title: const Text('تم تأكيد الطلب'),
          content: Text('تم استلام طلبك وحفظه بنجاح بإجمالي ${total} د.ل.'),
          actions: [
            TextButton(
              style: TextButton.styleFrom(foregroundColor: primaryMauve),
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text('حسناً'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('حدث خطأ أثناء حفظ الطلب، حاولي مرة أخرى'),
        ),
      );
    }
  }

  Widget _buildHeader() {
    return Row(
      children: [
        InkWell(
          onTap: () => Navigator.pop(context),
          borderRadius: BorderRadius.circular(24),
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: borderMauve),
            ),
            child: const Icon(Icons.arrow_back, color: coffeeDark),
          ),
        ),
        const Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'إتمام الطلب',
                style: TextStyle(
                  color: coffeeDark,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.shopping_bag_outlined, color: primaryMauve),
            ],
          ),
        ),
        const SizedBox(width: 46),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: backgroundBeige,
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
              children: [
                _buildHeader(),
                const SizedBox(height: 16),
                OrderSummaryCard(
                  items: widget.cart.items,
                  total: widget.cart.total,
                ),
                const SizedBox(height: 22),
                const Row(
                  children: [
                    Icon(Icons.location_on_outlined, color: primaryMauve),
                    SizedBox(width: 6),
                    Text(
                      'بيانات التوصيل',
                      style: TextStyle(
                        color: coffeeDark,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _nameController,
                  label: 'اسم المستلم',
                  error: 'الاسم مطلوب',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _phoneController,
                  label: 'رقم الهاتف',
                  error: 'رقم الهاتف مطلوب',
                  keyboardType: TextInputType.phone,
                  icon: Icons.phone_outlined,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _addressController,
                  label: 'عنوان التوصيل',
                  error: 'العنوان مطلوب',
                  icon: Icons.location_on_outlined,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _notesController,
                  label: 'ملاحظات إضافية (اختياري)',
                  icon: Icons.chat_bubble_outline,
                ),
                const SizedBox(height: 14),
                const PaymentRow(),
                const SizedBox(height: 14),
                const FeatureChips(),
                const SizedBox(height: 18),
                ConfirmButton(total: widget.cart.total, onTap: _submitOrder),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'بإتمام الطلب، توافقي على الشروط وسياسة التوصيل',
                    style: TextStyle(color: coffeeMuted, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// صفحة الطلبات (للمدير)
class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  late final Future<List<GiftOrder>> _orders = OrderRepository().getAll();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('الطلبات')),
        body: FutureBuilder<List<GiftOrder>>(
          future: _orders,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text('تعذر تحميل الطلبات'));
            }
            final orders = snapshot.data;
            if (orders == null) {
              return const Center(child: CircularProgressIndicator());
            }
            if (orders.isEmpty) {
              return const Center(child: Text('ما فيش طلبات'));
            }
            return ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, i) {
                final o = orders[i];
                return Card(
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: ListTile(
                    title: Text('${o.customerName} - ${o.phone}'),
                    subtitle: Text('${o.items}\n${o.address}'),
                    trailing: Text('${o.totalPrice} د.ل'),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}