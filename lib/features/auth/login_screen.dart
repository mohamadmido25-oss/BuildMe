import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../shared/providers/auth_provider.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/glass_card.dart';
import '../../shared/widgets/gradient_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: AppScaffold(
        child: Center(
          child: SingleChildScrollView(
            child: GlassCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/logo.png', width: 100),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    _isLogin ? "Welcome Back" : "Create Account",
                    style: AppTextStyles.onDark(AppTextStyles.displayMedium),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    _isLogin ? "Sign in to your Life OS" : "Start your journey with BuildMe",
                    style: AppTextStyles.subtitleDark(AppTextStyles.bodyMedium),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  TextField(
                    controller: _emailController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: "Email",
                      prefixIcon: Icon(Icons.email_outlined, color: Colors.white70),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: "Password",
                      prefixIcon: Icon(Icons.lock_outline, color: Colors.white70),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  GradientButton(
                    text: _isLogin ? "Sign In" : "Sign Up",
                    onPressed: () async {
                      final auth = context.read<AuthProvider>();
                      try {
                        if (_isLogin) {
                          await auth.signIn(_emailController.text, _passwordController.text);
                        } else {
                          await auth.signUp(_emailController.text, _passwordController.text);
                        }
                      } catch (e) {
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Error: $e")),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  // Google Sign In Button
                  OutlinedButton.icon(
                    onPressed: () async {
                      final auth = context.read<AuthProvider>();
                      try {
                        await auth.signInWithGoogle();
                      } catch (e) {
                        String errorMsg = e.toString();
                        if (errorMsg.contains("ApiException: 10")) {
                          errorMsg = "SHA-1 Fingerprint mismatch. Please verify SHA keys in Firebase Console.";
                        }
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Google Sign-In Error: $errorMsg")),
                        );
                      }
                    },
                    icon: Image.asset('assets/icons/google.png', width: 24, errorBuilder: (c, e, s) => const Icon(Icons.g_mobiledata_rounded, color: Colors.white)),
                    label: const Text("Continue with Google", style: TextStyle(color: Colors.white)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                      side: const BorderSide(color: Colors.white24),
                      shape: RoundedRectangleBorder(borderRadius: AppRadius.lg),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextButton(
                    onPressed: () => setState(() => _isLogin = !_isLogin),
                    child: Text(
                      _isLogin ? "Don't have an account? Sign Up" : "Already have an account? Sign In",
                      style: const TextStyle(color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
