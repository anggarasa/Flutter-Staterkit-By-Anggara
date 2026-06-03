import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:app_starterkit/configs/theme/app_colors.dart';
import 'package:app_starterkit/configs/theme/app_text_styles.dart';
import 'package:app_starterkit/features/auth_login/bloc/login_bloc.dart';
import 'package:app_starterkit/services/remote/configs/network_exceptions.dart';
import 'package:app_starterkit/utils/helper.dart';
import 'package:app_starterkit/widgets/buttons/app_filled_button.dart';
import 'package:app_starterkit/widgets/forms/labeled_text_field.dart';
import 'package:app_starterkit/widgets/overlay/loading_overlay.dart';
import 'package:app_starterkit/widgets/snack_bar/snack_bar.dart';

/// ============================================================================
/// LoginPage — Halaman login contoh yang mendemonstrasikan:
/// - BlocProvider untuk menyediakan LoginBloc
/// - BlocListener untuk menangani side effects (dialog, navigasi)
/// - Penggunaan widget kustom (AppFilledButton, LabeledTextField)
/// - Validasi form secara manual
/// ============================================================================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscurePassword = true;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateEmail() {
    final value = _emailController.text.trim();
    if (value.isEmpty) {
      _emailError = "Email atau nomor Whatsapp harus diisi";
    } else {
      _emailError = null;
    }
    setState(() {});
  }

  void _validatePassword() {
    final value = _passwordController.text.trim();
    if (value.isEmpty) {
      _passwordError = "Kata sandi harus diisi";
    } else if (value.length < 6) {
      _passwordError = "Kata sandi minimal 6 karakter";
    } else {
      _passwordError = null;
    }
    setState(() {});
  }

  bool _validateForm() {
    _validateEmail();
    _validatePassword();
    return [_emailError, _passwordError].every((e) => e == null);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(),
      child: Builder(
        builder: (context) {
          return BlocListener<LoginBloc, LoginState>(
            listener: (context, state) {
              state.whenOrNull(
                loading: () => showLoadingOverlay(context),
                success: (data) async {
                  if (context.mounted) {
                    context.pop(); // dismiss loading
                    context.pop(true); // return ke halaman sebelumnya
                  }
                },
                failed: (error) {
                  String errorMessage = "";
                  error.maybeWhen(
                    badResponse: (statusCode, message, data) =>
                        errorMessage = message ?? "",
                    orElse: () => errorMessage = "Terjadi Kesalahan",
                  );
                  context.pop(); // dismiss loading
                  showSnackBar(context, errorMessage);
                },
              );
            },
            child: Scaffold(
              backgroundColor: AppColors.white,
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    vertical: 44,
                    horizontal: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),

                      // --- Header ---
                      Center(
                        child: Column(
                          children: [
                            Text(
                              'Selamat Datang! 👋',
                              style: AppTextStyles.heading2,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Masuk untuk melanjutkan.',
                              style: AppTextStyles.bodyMedium,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 48),

                      // --- Email / Whatsapp Field ---
                      Text("Email atau Whatsapp",
                          style: AppTextStyles.bodySmall),
                      const SizedBox(height: 8),
                      LabeledTextField(
                        controller: _emailController,
                        hintText: "Masukkan di sini...",
                        prefixIcon: const Icon(Icons.person),
                        color: Colors.black,
                        radius: 10,
                        maxLength: 300,
                        onChanged: (value) {
                          if (_emailError != null) {
                            _emailError = null;
                            setState(() {});
                          }
                        },
                        errorText: _emailError,
                      ),
                      const SizedBox(height: 24),

                      // --- Password Field ---
                      Text("Kata Sandi", style: AppTextStyles.bodySmall),
                      const SizedBox(height: 8),
                      LabeledTextField(
                        controller: _passwordController,
                        hintText: "Masukkan kata sandi",
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          onPressed: () {
                            _obscurePassword = !_obscurePassword;
                            setState(() {});
                          },
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                        color: Colors.black,
                        radius: 10,
                        maxLength: 300,
                        obscureText: _obscurePassword,
                        onChanged: (value) {
                          if (_passwordError != null) {
                            _passwordError = null;
                            setState(() {});
                          }
                        },
                        errorText: _passwordError,
                      ),
                      const SizedBox(height: 32),

                      // --- Login Button ---
                      SizedBox(
                        width: double.infinity,
                        child: AppFilledButton(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          text: "Masuk",
                          backgroundColor: AppColors.primary,
                          radius: 12,
                          onPressed: () {
                            if (!_validateForm()) return;
                            final userContact =
                                _emailController.text.trim();
                            context.read<LoginBloc>().add(
                              LoginEvent.login(
                                userContact: handleUserContact(userContact),
                                password: _passwordController.text.trim(),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),

                      // --- Register Link ---
                      Center(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(text: "Belum punya akun?"),
                              TextSpan(
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // TODO: Navigasi ke halaman register
                                  },
                                text: " Daftar Sekarang",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.secondary,
                                ),
                              ),
                            ],
                          ),
                          style: AppTextStyles.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
