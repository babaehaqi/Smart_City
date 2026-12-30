import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';

/// Implements Figma `4-profile before login` (node 93:91).
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.authState,
    required this.onSignUpTap,
    required this.onLoginSuccess,
    this.showBackButton = false,
    this.onBack,
  });

  final AppAuthState authState;
  final VoidCallback onSignUpTap;
  final VoidCallback onLoginSuccess;
  final bool showBackButton;
  final VoidCallback? onBack;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _showPasswordError = false;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    final success = widget.authState.signIn(
      identifier: _identifierController.text,
      password: _passwordController.text,
    );
    if (!success) {
      setState(() => _showPasswordError = true);
      return;
    }
    setState(() => _showPasswordError = false);
    widget.onLoginSuccess();
  }

  void _handleGoogleSignIn() {
    widget.authState.signInWithGoogle();
    widget.onLoginSuccess();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(27, 24, 27, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.showBackButton)
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: AppColors.primaryNavy,
                    ),
                    onPressed:
                        widget.onBack ?? () => Navigator.of(context).maybePop(),
                  ),
                ),
              if (widget.showBackButton) const SizedBox(height: 10),

              // Top banner placeholder matching Figma node 102:88 (347 x 115)
              Container(
                height: 115,
                color: AppColors.bannerPlaceholder,
              ),
              const SizedBox(height: 27),

              // Greeting title (node 102:85)
              const Text(
                'Selamat Datang Pengguna JIR',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textBlack,
                ),
              ),
              const SizedBox(height: 36),

              // Username/Email input (nodes 93:94, 103:92, 103:95)
              _AuthTextField(
                controller: _identifierController,
                hintText: 'Username/Email',
                iconPath: AppAssets.icUser,
                keyboardType: TextInputType.emailAddress,
                onChanged: (_) {
                  if (_showPasswordError) {
                    setState(() => _showPasswordError = false);
                  }
                },
              ),
              const SizedBox(height: 26),

              // Password input (nodes 102:89, 103:98, 103:101)
              _AuthTextField(
                controller: _passwordController,
                hintText: 'Password',
                iconPath: AppAssets.icLock,
                obscureText: true,
                onChanged: (_) {
                  if (_showPasswordError) {
                    setState(() => _showPasswordError = false);
                  }
                },
              ),
              const SizedBox(height: 9),

              // Inline error feedback matching Figma node 119:183
              SizedBox(
                height: 18,
                child: _showPasswordError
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
                            'Password Incorrect',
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

              // Sign In button (node 149:455)
              SizedBox(
                height: 58,
                child: ElevatedButton(
                  onPressed: _handleSignIn,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryNavy,
                    foregroundColor: AppColors.textWhite,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Sign In',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Forgot Password? (node 103:106)
              Center(
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Fitur reset kata sandi dikirim ke email'),
                      ),
                    );
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                      color: AppColors.linkBlue,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),

              // OR divider (node 119:185)
              const Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: AppColors.divider,
                      thickness: 1,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'OR',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w300,
                        color: AppColors.textBlack,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: AppColors.divider,
                      thickness: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Sign In with Google button (node 119:186)
              Container(
                height: 58,
                decoration: BoxDecoration(
                  color: AppColors.inputFill,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadowColor,
                      offset: Offset(0, 4),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _handleGoogleSignIn,
                    borderRadius: BorderRadius.circular(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AppAssets.googleLogo,
                          width: 28,
                          height: 28,
                        ),
                        const SizedBox(width: 16),
                        const Text(
                          'Sign In with Google',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 56),

              // Don't Have An Account? Sign Up (node 119:187)
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text(
                    'Don’t Have An Account? ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textBlack,
                    ),
                  ),
                  GestureDetector(
                    onTap: widget.onSignUpTap,
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        color: AppColors.linkBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthTextField extends StatelessWidget {
  const _AuthTextField({
    required this.controller,
    required this.hintText,
    required this.iconPath,
    this.obscureText = false,
    this.keyboardType,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hintText;
  final String iconPath;
  final bool obscureText;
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
              width: 16,
              height: 16,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 58,
            minHeight: 16,
          ),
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
