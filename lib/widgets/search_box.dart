import 'package:flutter/material.dart';
import 'app_colors.dart';

class SearchBox extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const SearchBox({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'ابحثي عن بوكس، تغليف مناسبات، أو ورد...',
        hintStyle: const TextStyle(color: coffeeMuted, fontSize: 13.5),
        prefixIcon: const Icon(Icons.search_rounded, color: coffeeMuted),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                onPressed: onClear,
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: coffeeDark.withValues(alpha: 0.12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primaryMauve, width: 1.4),
        ),
      ),
    );
  }
}

class HomeHeader extends StatelessWidget {
  final int cartCount;
  final VoidCallback onLogout;
  final VoidCallback onCart;

  final VoidCallback? onOrders; // للمدير فقط

  const HomeHeader({
    super.key,
    required this.cartCount,
    required this.onLogout,
    required this.onCart,
    this.onOrders,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أهلاً بك 👋', style: TextStyle(color: coffeeMuted)),
              Text(
                'شغف للهدايا',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: coffeeDark,
                ),
              ),
            ],
          ),
        ),
        if (onOrders != null) ...[
          IconButton.outlined(
            tooltip: 'الطلبات',
            onPressed: onOrders,
            icon: const Icon(Icons.receipt_long_outlined, color: coffeeDark),
          ),
          const SizedBox(width: 8),
        ],
        IconButton.outlined(
          tooltip: 'تسجيل الخروج',
          onPressed: onLogout,
          icon: const Icon(Icons.logout_rounded, color: coffeeDark),
        ),
        const SizedBox(width: 8),
        Badge(
          label: Text('${cartCount}'),
          backgroundColor: primaryMauve,
          isLabelVisible: cartCount > 0,
          child: IconButton.outlined(
            onPressed: onCart,
            icon: const Icon(Icons.shopping_cart_outlined, color: coffeeDark),
          ),
        ),
      ],
    );
  }
}

class TopBanner extends StatelessWidget {
  final bool isAdmin;
  final VoidCallback onShop;

  const TopBanner({super.key, required this.isAdmin, required this.onShop});

  @override
  Widget build(BuildContext context) {
    final admin = isAdmin;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: primaryMauve,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  admin ? 'لوحة المدير' : 'تغليف أنيق\nوتنسيق خاص',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  admin
                      ? 'أضيفي وعدلي واحذفي المنتجات'
                      : 'لكل مناسبة هدية تليق بها',
                  style: const TextStyle(color: Colors.white70),
                ),
                if (!admin) ...[
                  const SizedBox(height: 10),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: accentOrange,
                    ),
                    onPressed: onShop,
                    child: const Text('تسوقي الآن'),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 90,
            height: 90,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: admin ? softMauve : Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: admin
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
            ),
            child: admin
                ? const Icon(
                    Icons.admin_panel_settings_outlined,
                    color: primaryMauve,
                    size: 42,
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'images/image.png',
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.card_giftcard_rounded,
                        color: primaryMauve,
                        size: 42,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}