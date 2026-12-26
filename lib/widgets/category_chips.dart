import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import 'app_colors.dart';

class CategoryChips extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onSelected;

  const CategoryChips({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final selected = category == selectedCategory;
          return ChoiceChip(
            label: Text(category),
            selected: selected,
            onSelected: (_) => onSelected(category),
            selectedColor: primaryMauve,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              color: selected ? Colors.white : coffeeDark,
              fontWeight: selected ? FontWeight.bold : FontWeight.w500,
              fontSize: 12.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: selected
                    ? primaryMauve
                    : coffeeDark.withValues(alpha: 0.12),
              ),
            ),
          );
        },
      ),
    );
  }
}

class FeatureChips extends StatelessWidget {
  const FeatureChips({super.key});

  Widget _chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderMauve),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: primaryMauve),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(color: coffeeDark, fontSize: 12.5)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _chip(Icons.local_shipping_outlined, 'توصيل سريع'),
        _chip(Icons.lock_outline, 'دفع آمن'),
        _chip(Icons.card_giftcard, 'تغليف مميز'),
      ],
    );
  }
}

class FeaturePill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final Color textColor;
  final Color badgeBg;

  const FeaturePill({
    super.key,
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.textColor,
    required this.badgeBg,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: badgeBg, shape: BoxShape.circle),
          child: Icon(icon, size: 21, color: iconColor),
        ),
        const SizedBox(height: 7),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ],
    );
  }
}

class WelcomeFeatures extends StatelessWidget {
  const WelcomeFeatures({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: roseAccent.withValues(alpha: 0.32)),
        boxShadow: [
          BoxShadow(
            color: mauvePrimary.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FeaturePill(
            icon: Icons.local_shipping_outlined,
            label: 'توصيل',
            iconColor: mauvePrimary,
            textColor: textDark,
            badgeBg: softRoseBg,
          ),
          FeaturePill(
            icon: Icons.auto_awesome_outlined,
            label: 'تنسيق',
            iconColor: mauvePrimary,
            textColor: textDark,
            badgeBg: softMauveBg,
          ),
          FeaturePill(
            icon: Icons.card_giftcard_outlined,
            label: 'تغليف راقٍ',
            iconColor: mauvePrimary,
            textColor: textDark,
            badgeBg: softRoseBg,
          ),
        ],
      ),
    );
  }
}

class WelcomeLogo extends StatelessWidget {
  const WelcomeLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 156,
      height: 156,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [roseAccent, mauvePrimary],
        ),
        boxShadow: [
          BoxShadow(
            color: mauvePrimary.withValues(alpha: 0.24),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        ),
        padding: const EdgeInsets.all(3),
        child: ClipOval(
          child: Image.asset(
            'images/s1.jpeg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: softMauveBg,
              child: const Icon(
                Icons.card_giftcard,
                size: 58,
                color: mauvePrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StartButton extends StatelessWidget {
  const StartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [mauveDeep, mauvePrimary, Color(0xFF9C5E96)],
        ),
        boxShadow: [
          BoxShadow(
            color: mauvePrimary.withValues(alpha: 0.32),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        },
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'تصفح الهدايا',
              style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward, size: 20),
          ],
        ),
      ),
    );
  }
}