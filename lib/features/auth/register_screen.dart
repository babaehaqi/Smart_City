import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';

/// Implements Figma `5-register` (node 103:108).
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    required this.authState,
    required this.onRegisterSuccess,
  });

  final AppAuthState authState;
  final VoidCallback onRegisterSuccess;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptedTerms = false;
  bool _passwordMismatch = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    final pass = _passwordController.text;
    final confirm = _confirmPasswordController.text;

    if (pass.isEmpty || pass != confirm) {
      setState(() => _passwordMismatch = true);
      return;
    }

    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap setujui syarat, ketentuan, dan kebijakan privasi'),
        ),
      );
      return;
    }

    setState(() => _passwordMismatch = false);
    widget.authState.register(
      username: _usernameController.text,
      email: _emailController.text,
      password: pass,
    );
    widget.onRegisterSuccess();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(27, 20, 27, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Subtle back button so users can return to Login/Lapor
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: AppColors.primaryNavy,
                  ),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ),
              const SizedBox(height: 10),

              // Top banner placeholder matching Figma node 103:132 (347 x 115)
              Container(
                height: 115,
                color: AppColors.bannerPlaceholder,
              ),
              const SizedBox(height: 27),

              // Greeting title (node 103:131)
              const Text(
                'Selamat Datang Pengguna JIR',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textBlack,
                ),
              ),
              const SizedBox(height: 20),

              // Username
              _RegisterField(
                controller: _usernameController,
                hintText: 'Username',
                iconPath: AppAssets.icUser,
              ),
              const SizedBox(height: 24),

              // Email
              _RegisterField(
                controller: _emailController,
                hintText: 'Email',
                iconPath: AppAssets.icMail,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 24),

              // Password
              _RegisterField(
                controller: _passwordController,
                hintText: 'Password',
                iconPath: AppAssets.icLock,
                obscureText: _obscurePassword,
                showVisibilityToggle: true,
                onToggleVisibility: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                onChanged: (_) {
                  if (_passwordMismatch) {
                    setState(() => _passwordMismatch = false);
                  }
                },
              ),
              const SizedBox(height: 24),

              // Confirm Password
              _RegisterField(
                controller: _confirmPasswordController,
                hintText: 'Confirm Password',
                iconPath: AppAssets.icLock,
                obscureText: _obscureConfirmPassword,
                showVisibilityToggle: true,
                onToggleVisibility: () => setState(
                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                ),
                onChanged: (_) {
                  if (_passwordMismatch) {
                    setState(() => _passwordMismatch = false);
                  }
                },
              ),
              const SizedBox(height: 8),

              // Inline mismatch error matching Figma node 119:181
              SizedBox(
                height: 18,
                child: _passwordMismatch
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SvgPicture.asset(
                            AppAssets.icErrorInfo,
                            width: 14,
                            height: 14,
                          ),
                          const SizedBox(width: 5),
                          const Text(
                            'Password doesn’t match',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w300,
                              color: AppColors.errorTextRed,
                            ),
                          ),
                        ],
                      )
                    : null,
              ),
              const SizedBox(height: 16),

              // Terms & privacy checkbox (node 149:471)
              GestureDetector(
                onTap: () => setState(() => _acceptedTerms = !_acceptedTerms),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: _acceptedTerms
                            ? AppColors.primaryNavy
                            : AppColors.checkboxFill,
                        borderRadius: BorderRadius.circular(3),
                        border: Border.all(
                          color: _acceptedTerms
                              ? AppColors.primaryNavy
                              : AppColors.checkboxBorder,
                          width: 1,
                        ),
                      ),
                      child: _acceptedTerms
                          ? const Icon(
                              Icons.check,
                              size: 12,
                              color: AppColors.textWhite,
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w200,
                            color: AppColors.textBlack,
                            height: 1.3,
                          ),
                          children: [
                            TextSpan(
                              text: 'I have read and Accept the general ',
                            ),
                            TextSpan(
                              text: 'terms, use, and privacy policy',
                              style: TextStyle(color: AppColors.linkBlue),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),

              // Primary button (matching Figma node 149:455)
              SizedBox(
                height: 58,
                child: ElevatedButton(
                  onPressed: _handleRegister,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryNavy,
                    foregroundColor: AppColors.textWhite,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RegisterField extends StatelessWidget {
  const _RegisterField({
    required this.controller,
    required this.hintText,
    required this.iconPath,
    this.obscureText = false,
    this.showVisibilityToggle = false,
    this.onToggleVisibility,
    this.keyboardType,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final String iconPath;
  final bool obscureText;
  final bool showVisibilityToggle;
  final VoidCallback? onToggleVisibility;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.inputBorder, width: 1),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: const TextStyle(
          fontSize: 13,
          color: AppColors.textBlack,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 26, right: 16),
            child: SvgPicture.asset(
              iconPath,
              width: 17,
              height: 16,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 58,
            minHeight: 16,
          ),
          suffixIcon: showVisibilityToggle
              ? IconButton(
                  onPressed: onToggleVisibility,
                  icon: obscureText
                      ? SvgPicture.asset(
                          AppAssets.icEyeOff,
                          width: 19,
                          height: 16,
                        )
                      : const Icon(
                          Icons.visibility_outlined,
                          size: 20,
                          color: AppColors.primarySlate,
                        ),
                )
              : null,
          hintText: hintText,
          hintStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w200,
            color: AppColors.textBlack,
          ),
        ),
      ),
    );
  }
}
