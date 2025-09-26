import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery/core/shared/auth.dart';
import 'package:food_delivery/features/auth/bloc/auth_bloc.dart';
// TODO: غيّر المسار حسب مشروعك
// import 'package:your_app/services/api_auth.dart';

class SingupView extends StatefulWidget {
  const SingupView({super.key});

  @override
  State<SingupView> createState() => _SingupViewState();
}

class _SingupViewState extends State<SingupView> {
  final _formKey = GlobalKey<FormState>();

  final _emailC = TextEditingController();
  final _nameC = TextEditingController();
  final _passwordC = TextEditingController();

  final _emailF = FocusNode();
  final _nameF = FocusNode();
  final _passwordF = FocusNode();

  // Gesture recognizers لروابط الشروط والخصوصية (لتفادي تسريب الموارد)
  late final TapGestureRecognizer _tosRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  bool _obscure = true;
  bool _agree = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _tosRecognizer = TapGestureRecognizer()..onTap = _openTerms;
    _privacyRecognizer = TapGestureRecognizer()..onTap = _openPrivacy;
  }

  // ---------- Validators ----------
  String? _emailValidator(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Email is required';
    final re = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    if (!re.hasMatch(value)) return 'Enter a valid email';
    return null;
  }

  String? _nameValidator(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'User name is required';
    if (value.length < 3) return 'Use at least 3 characters';
    // يدعم العربية والإنجليزية والمسافة والشرطة والاقتباس الفردي
    final ok = RegExp(
      r"^[A-Za-z\u0621-\u064A][A-Za-z\u0621-\u064A '\-]{2,}$",
    ).hasMatch(value);
    if (!ok) return "Only letters (EN/AR), spaces, - and '";
    return null;
  }

  String? _passwordValidator(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Use at least 8 characters';
    final hasLetter = RegExp(r'[A-Za-z]').hasMatch(value);
    final hasDigit = RegExp(r'\d').hasMatch(value);
    final hasSpecial = RegExp(
      r'[!@#\$%^&*(),.?":{}|<>_\-~`+=\\/\[\];]',
    ).hasMatch(value);
    if (!(hasLetter && hasDigit && hasSpecial)) {
      return 'Include letter, number & symbol';
    }
    return null;
  }

  // ---------- Submit ----------
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      context.read<AuthBloc>().add(
            RegisterEvent(
              email: _emailC.text.trim(),
              fullName: _nameC.text.trim(),
              password: _passwordC.text,
            ),
          );
    } catch (_) {
      setState(() => _isSubmitting = false);
    }
  }

  // ---------- UI helpers ----------
  InputDecoration _decoration({
    required String label,
    String? hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  void _openTerms() {
    // TODO: افتح صفحة الشروط
  }

  void _openPrivacy() {
    // TODO: افتح صفحة الخصوصية
  }

  @override
  void dispose() {
    _emailC.dispose();
    _nameC.dispose();
    _passwordC.dispose();
    _emailF.dispose();
    _nameF.dispose();
    _passwordF.dispose();
    _tosRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        setState(() => _isSubmitting = false);

        if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }

        if (state is AuthSuccess) {
          saveToken(state.token);
          Navigator.pushReplacementNamed(context, '/home');
        }
            },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Create your new\naccount.',
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Create an account to start looking for the food you like',
                  style: textTheme.bodyMedium?.copyWith(color: Colors.black54),
                ),
                const SizedBox(height: 28),

                // ---------- Form ----------
                Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Email Address', style: textTheme.labelLarge),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _emailC,
                        focusNode: _emailF,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: _decoration(
                          label: 'Email Address',
                          hint: 'name@example.com',
                          prefixIcon: const Icon(Icons.email_outlined),
                        ),
                        validator: _emailValidator,
                        onFieldSubmitted: (_) => _nameF.requestFocus(),
                      ),
                      const SizedBox(height: 16),

                      Text('User Name', style: textTheme.labelLarge),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameC,
                        focusNode: _nameF,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        decoration: _decoration(
                          label: 'User Name',
                          prefixIcon: const Icon(Icons.person_outline),
                        ),
                        validator: _nameValidator,
                        onFieldSubmitted: (_) => _passwordF.requestFocus(),
                      ),
                      const SizedBox(height: 16),

                      Text('Password', style: textTheme.labelLarge),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _passwordC,
                        focusNode: _passwordF,
                        obscureText: _obscure,
                        textInputAction: TextInputAction.done,
                        decoration: _decoration(
                          label: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            onPressed: () =>
                                setState(() => _obscure = !_obscure),
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                        validator: _passwordValidator,
                        onFieldSubmitted: (_) => _submit(),
                      ),
                      const SizedBox(height: 12),

                      // ---------- Terms ----------
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: _agree,
                            onChanged: (v) =>
                                setState(() => _agree = v ?? false),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            side: const BorderSide(color: Colors.orange),
                            activeColor: Colors.orange,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.black87,
                                ),
                                children: [
                                  const TextSpan(text: 'I Agree with '),
                                  TextSpan(
                                    text: 'Terms of Service',
                                    style: const TextStyle(
                                      color: Colors.orange,
                                    ),
                                    recognizer: _tosRecognizer,
                                  ),
                                  const TextSpan(text: ' and '),
                                  TextSpan(
                                    text: 'Privacy Policy',
                                    style: const TextStyle(
                                      color: Colors.orange,
                                    ),
                                    recognizer: _privacyRecognizer,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // ---------- Register button ----------
                      SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          onPressed: (_agree && !_isSubmitting)
                              ? _submit
                              : null,
                          style: ElevatedButton.styleFrom(
                            shape: const StadiumBorder(),
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                          ),
                          child: _isSubmitting
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('Register'),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Or sign in with',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 16),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SocialCircle(icon: Icons.g_mobiledata),
                    SizedBox(width: 12),
                    _SocialCircle(icon: Icons.facebook),
                    SizedBox(width: 12),
                    _SocialCircle(icon: Icons.apple),
                  ],
                ),
                const SizedBox(height: 24),

                Center(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text('Already have an account? '),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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

class _SocialCircle extends StatelessWidget {
  const _SocialCircle({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 24,
      backgroundColor: Colors.grey.shade200,
      child: Icon(icon),
    );
  }
}
