import 'package:flutter/material.dart';
import '../repositories.dart';
import '../widgets/app_colors.dart';
import '../widgets/app_text_field.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final UserRepository _users = UserRepository();

  bool _obscurePassword = true;
  bool _loading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    // البحث عن المستخدم في جدول users
    final user = await _users.login(
      _usernameController.text.trim(),
      _passwordController.text.trim(),
    );

    if (!mounted) return;
    setState(() => _loading = false);

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('اسم المستخدم أو كلمة المرور غير صحيحة'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم تسجيل الدخول بصلاحية: ${user.roleName}'),
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomeScreen(user: user)),
    );
  }

  // تسجيل مستخدم جديد (بدور عميل)
  Future<void> _registerUser(String username, String password) async {
    final created = await _users.register(username, password);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          created ? 'تم إنشاء الحساب، سجّلي الدخول' : 'اسم المستخدم مستعمل',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: backgroundBeige,
        body: Stack(
          children: [
            ListView(
              padding: EdgeInsets.zero,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(36),
                  ),
                  child: Image.asset(
                    'images/s2.jpeg',
                    height: 280,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      height: 280,
                      color: const Color(0xFFF3EBF0),
                      child: const Icon(
                        Icons.card_giftcard,
                        size: 90,
                        color: primaryMauve,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        'شغف للهدايا',
                        style: TextStyle(
                          color: primaryMauve,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      LoginCard(
                        formKey: _formKey,
                        username: _usernameController,
                        password: _passwordController,
                        obscure: _obscurePassword,
                        loading: _loading,
                        onToggle: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        onLogin: _login,
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () =>
                            showSignupDialog(context, _registerUser),
                        child: const Text('ما عندك حساب؟ سجّلي الآن'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // زر الرجوع (يظهر لو في صفحة قبل)
            if (Navigator.of(context).canPop())
              SafeArea(
                child: Align(
                  alignment: AlignmentDirectional.topStart,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: primaryMauve),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}