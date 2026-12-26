import 'package:flutter/material.dart';
import '../cart.dart';
import '../models.dart';
import 'app_colors.dart';

class ProductCard extends StatelessWidget {
  final GiftProduct product;
  final int imageIndex;
  final int quantity;
  final bool canManage;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ProductCard({
    super.key,
    required this.product,
    this.imageIndex = 0,
    this.quantity = 0,
    required this.canManage,
    required this.onAdd,
    required this.onRemove,
    required this.onEdit,
    required this.onDelete,
  });

  // عرض الصورة كبيرة وتقدر تكبرها بإصبعين
  void _showImage(BuildContext context, String image) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: InteractiveViewer(
                  maxScale: 4,
                  child: Image.asset(
                    image,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                    errorBuilder: (_, _, _) =>
                        Icon(product.icon, color: Colors.white, size: 80),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: IconButton.filled(
                  tooltip: 'إغلاق',
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // صور كل صنف
    const images = {
      'دباديب': [
        'images/box7.jpeg',
        'images/box8.jpeg',
        'images/box9.jpeg',
        'images/box10.jpeg',
      ],
      'بوكسات هدايا': [
        'images/boxs1.jpeg',
        'images/boxs2.jpeg',
        'images/boxs3.jpeg',
      ],
      'تغليف مناسبات': [
        'images/my1.jpeg',
        'images/my2.jpeg',
        'images/boxx4.jpg',
      ],
      'باقات ورد': [
        'images/flower1.jpg',
        'images/flower2.jpg',
        'images/flower3.jpg',
      ],
    };
    final list = images[product.category] ?? ['images/s2.jpeg'];
    // الصورة حسب ترتيب المنتج داخل صنفه
    final image = list[imageIndex % list.length];

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: coffeeDark.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // الضغط على الصورة يفتحها كبيرة
                GestureDetector(
                  onTap: () => _showImage(context, image),
                  child: Container(
                    color: softMauve,
                    child: Image.asset(
                      image,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) =>
                          Icon(product.icon, color: primaryMauve, size: 48),
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 8,
                  start: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      product.category,
                      style: const TextStyle(color: primaryMauve, fontSize: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: coffeeDark,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  product.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: coffeeMuted, fontSize: 12),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          '${product.price} د.ل',
                          style: const TextStyle(
                            color: coffeeDark,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    // تعديل وحذف للمدير فقط
                    if (canManage) ...[
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        tooltip: 'تعديل',
                        icon: const Icon(
                          Icons.edit_outlined,
                          color: primaryMauve,
                          size: 19,
                        ),
                        onPressed: onEdit,
                      ),
                      const SizedBox(width: 2),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        tooltip: 'حذف',
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.red.shade400,
                          size: 19,
                        ),
                        onPressed: onDelete,
                      ),
                      const SizedBox(width: 4),
                    ],
                    // أزرار الكمية: - والعدد ثم +
                    if (quantity > 0) ...[
                      InkWell(
                        onTap: onRemove,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: softMauve,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.remove,
                            size: 16,
                            color: coffeeDark,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          '$quantity',
                          style: const TextStyle(
                            color: coffeeDark,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                    IconButton.filled(
                      visualDensity: VisualDensity.compact,
                      constraints: const BoxConstraints(
                        minWidth: 30,
                        minHeight: 30,
                      ),
                      padding: EdgeInsets.zero,
                      style: IconButton.styleFrom(
                        backgroundColor: primaryMauve,
                        foregroundColor: Colors.white,
                      ),
                      tooltip: 'إضافة',
                      icon: const Icon(Icons.add, size: 18),
                      onPressed: onAdd,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// يرجع المنتج الجديد أو المعدل، و null لو انلغت العملية
Future<GiftProduct?> showProductDialog(
  BuildContext context, {
  required List<String> categories,
  GiftProduct? product,
}) async {
  final titleC = TextEditingController(text: product?.title ?? '');
  final descC = TextEditingController(text: product?.description ?? '');
  final priceC = TextEditingController(
    text: product == null ? '' : product.price.toString(),
  );
  String category = product?.category ?? categories.first;
  final formKey = GlobalKey<FormState>();

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => Directionality(
      textDirection: TextDirection.rtl,
      child: StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(product == null ? 'إضافة منتج جديد' : 'تعديل المنتج'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: titleC,
                    decoration: const InputDecoration(labelText: 'اسم المنتج'),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'اسم المنتج مطلوب'
                        : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: descC,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'الوصف'),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: priceC,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'السعر (د.ل)'),
                    validator: (v) {
                      final n = int.tryParse((v ?? '').trim());
                      if (n == null || n <= 0) return 'أدخل سعراً صحيحاً';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'التصنيف',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    children: categories.map((c) {
                      final selected = c == category;
                      return ChoiceChip(
                        label: Text(c),
                        selected: selected,
                        selectedColor: primaryMauve,
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : coffeeDark,
                          fontSize: 12.5,
                        ),
                        onSelected: (_) => setDialogState(() => category = c),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryMauve,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                Navigator.pop(ctx, true);
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    ),
  );

  if (saved != true) return null;

  return GiftProduct(
    id: product?.id,
    title: titleC.text.trim(),
    description: descC.text.trim(),
    price: int.parse(priceC.text.trim()),
    category: category,
  );
}

Future<bool?> showDeleteDialog(BuildContext context, GiftProduct product) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        title: const Text('حذف المنتج'),
        content: Text('هل تريد حذف "${product.title}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    ),
  );
}

class OrderSummaryCard extends StatelessWidget {
  final List<CartItem> items;
  final int total;

  const OrderSummaryCard({super.key, required this.items, required this.total});

  Widget _buildLineCard(CartItem line) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: coffeeDark.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: softMauve,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.card_giftcard, color: primaryMauve),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.product.title,
                  style: const TextStyle(
                    color: coffeeDark,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'الكمية: ${line.quantity}',
                  style: const TextStyle(color: coffeeMuted, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: coffeeDark)),
          Text(value, style: TextStyle(color: valueColor ?? coffeeDark)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: softMauve,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderMauve),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.card_giftcard, color: primaryMauve),
              SizedBox(width: 8),
              Text(
                'ملخص الطلب ✨',
                style: TextStyle(
                  color: coffeeDark,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text('السلة فاضية', style: TextStyle(color: coffeeMuted)),
            )
          else
            ...items.map(_buildLineCard),
          const SizedBox(height: 4),
          _summaryRow('قيمة الطلب:', '${total} د.ل'),
          _summaryRow('التوصيل:', 'حسب العنوان', valueColor: primaryMauve),
          const Divider(color: borderMauve, height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'المجموع الكلي:',
                style: TextStyle(
                  color: coffeeDark,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: accentOrange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${total} د.ل',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PaymentRow extends StatelessWidget {
  const PaymentRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderMauve),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: softMauve,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.payments_outlined,
              size: 20,
              color: primaryMauve,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'طريقة الدفع: الدفع عند الاستلام',
              style: TextStyle(color: coffeeDark),
            ),
          ),
          const Icon(Icons.check_circle, color: primaryMauve),
        ],
      ),
    );
  }
}

class ConfirmButton extends StatelessWidget {
  final int total;
  final VoidCallback onTap;

  const ConfirmButton({super.key, required this.total, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: primaryMauve,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: primaryMauve.withValues(alpha: 0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            const Spacer(),
            Text(
              'تأكيد الطلب  •  ${total} د.ل',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward, color: Colors.white),
          ],
        ),
      ),
    );
  }
}