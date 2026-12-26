 import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? error; // لو فاضي يكون الحقل اختياري
  final TextInputType? keyboardType;
  final IconData? icon;
  final int maxLines;

  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.error,
    this.keyboardType,
    this.icon,
    this.maxLines = 1,
  });

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        prefixIcon: icon == null
            ? null
            : Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7DEDE),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: const Color(0xFF7A4E63)),
                ),
              ),
        enabledBorder: _border(const Color(0xFFE5D5C5)),
        focusedBorder: _border(const Color(0xFF7A4E63)),
        errorBorder: _border(Colors.red.shade300),
        focusedErrorBorder: _border(Colors.red.shade300),
      ),
      validator: error == null
          ? null
          : (v) => (v == null || v.trim().isEmpty) ? error : null,
    );
  }
}

InputDecoration loginDecoration(String label, IconData icon, {Widget? suffix}) {
  return InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.white,
    prefixIcon: Icon(icon, color: primaryMauve, size: 20),
    suffixIcon: suffix,
    contentPadding: const EdgeInsets.symmetric(vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color(0xFFEBD3E3)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color(0xFFEBD3E3)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: primaryMauve, width: 1.5),
    ),
  );
}

class LoginCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController username;
  final TextEditingController password;
  final bool obscure;
  final bool loading;
  final VoidCallback onToggle;
  final VoidCallback onLogin;

  const LoginCard({
    super.key,
    required this.formKey,
    required this.username,
    required this.password,
    required this.obscure,
    required this.loading,
    required this.onToggle,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: primaryMauve.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            const Text(
              'تسجيل الدخول',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: username,
              decoration: loginDecoration('اسم المستخدم', Icons.person_outline),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'اسم المستخدم مطلوب' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: password,
              obscureText: obscure,
              decoration: loginDecoration(
                'كلمة المرور',
                Icons.lock_outline,
                suffix: IconButton(
                  icon: Icon(
                    obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: primaryMauve,
                    size: 20,
                  ),
                  onPressed: onToggle,
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'كلمة المرور مطلوبة' : null,
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: loading ? null : onLogin,
                style: FilledButton.styleFrom(
                  backgroundColor: primaryMauve,
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  loading ? 'لحظة...' : 'دخول',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showSignupDialog(
  BuildContext context,
  Future<void> Function(String, String) onRegister,
) {
  final signupKey = GlobalKey<FormState>();
  final u = TextEditingController();
  final p = TextEditingController();
  final c = TextEditingController();

  showDialog(
    context: context,
    builder: (ctx) => Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: backgroundBeige,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'حساب جديد',
          style: TextStyle(color: primaryMauve, fontWeight: FontWeight.bold),
        ),
        content: Form(
          key: signupKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: u,
                  decoration: loginDecoration(
                    'اسم المستخدم',
                    Icons.person_outline,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'اسم المستخدم مطلوب'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: p,
                  obscureText: true,
                  decoration: loginDecoration(
                    'كلمة المرور',
                    Icons.lock_outline,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'كلمة المرور مطلوبة'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: c,
                  obscureText: true,
                  decoration: loginDecoration(
                    'تأكيد كلمة المرور',
                    Icons.lock_outline,
                  ),
                  validator: (v) =>
                      v != p.text ? 'كلمة المرور غير متطابقة' : null,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء', style: TextStyle(color: primaryMauve)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryMauve,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              if (!signupKey.currentState!.validate()) return;
              Navigator.pop(ctx);
              await onRegister(u.text.trim(), p.text.trim());
            },
            child: const Text('تسجيل'),
          ),
        ],
      ),
    ),
  );
}