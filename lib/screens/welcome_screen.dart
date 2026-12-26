import 'package:flutter/material.dart';
import '../widgets/app_colors.dart';
import '../widgets/category_chips.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [softRoseBg, softMauveBg, warmCreamBg],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // شارة علوية موف ووردي ناعم
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.88),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: roseAccent.withValues(alpha: 0.45),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: mauvePrimary.withValues(alpha: 0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Text(
                      '✨ تشكيلة مختارة بعناية',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: mauvePrimary,
                      ),
                    ),
                  ),

                  // المنطقة الوسطى: صورة دائرية + العنوان + الوصف + المزايا
                  Column(
                    children: [
                      const WelcomeLogo(),
                      const SizedBox(height: 24),
                      const Text(
                        'شغف للهدايا',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'هدايا مصممة بحب وتغليف أنيق\nيصنع الفارق في كل مناسبة',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.5,
                          height: 1.55,
                          color: textMuted,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const WelcomeFeatures(),
                    ],
                  ),

                  // زر الانتقال لصفحة تسجيل الدخول
                  const StartButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}