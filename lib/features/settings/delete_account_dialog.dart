import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';

/// Displays Figma `8-delete acc` (node 145:476) as a modal overlay over Settings.
Future<bool?> showDeleteAccountDialog({
  required BuildContext context,
  required AppAuthState authState,
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierColor: AppColors.modalOverlay,
    builder: (context) => DeleteAccountDialog(authState: authState),
  );
}

/// Implements Figma `8-delete acc` modal card (node 156:586).
class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({
    super.key,
    required this.authState,
  });

  final AppAuthState authState;

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _showWarningBanner = true;
  String? _errorText;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _handleDelete() {
    if (!widget.authState.verifyPassword(_passwordController.text)) {
      setState(() => _errorText = 'Please insert a valid password');
      return;
    }
    widget.authState.deleteAccount();
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 353),
        padding: const EdgeInsets.fromLTRB(32, 26, 32, 22),
        decoration: BoxDecoration(
          color: AppColors.textWhite,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: AppColors.splashLightBg,
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowColor,
              offset: Offset(0, 4),
              blurRadius: 4,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title: DELETE ACCOUNT (node 145:544)
            const Center(
              child: Text(
                'DELETE ACCOUNT',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Outlined red Password input with floating label (node 145:582)
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              onChanged: (_) {
                if (_errorText != null) {
                  setState(() => _errorText = null);
                }
              },
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textBlack,
              ),
              decoration: InputDecoration(
                isDense: true,
                labelText: 'Password',
                floatingLabelBehavior: FloatingLabelBehavior.always,
                labelStyle: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textBlack,
                  letterSpacing: 0.6,
                ),
                hintText: 'Please insert your Password',
                hintStyle: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w200,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textBlack,
                ),
                errorText: _errorText,
                errorStyle: const TextStyle(fontSize: 10),
                contentPadding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(3),
                  borderSide: const BorderSide(
                    color: AppColors.dangerRed,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(3),
                  borderSide: const BorderSide(
                    color: AppColors.dangerRed,
                    width: 1.8,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(3),
                  borderSide: const BorderSide(
                    color: AppColors.dangerRed,
                    width: 1.5,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(3),
                  borderSide: const BorderSide(
                    color: AppColors.dangerRed,
                    width: 1.8,
                  ),
                ),
                suffixIcon: IconButton(
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  icon: _obscurePassword
                      ? SvgPicture.asset(
                          AppAssets.icEyeOff,
                          width: 19,
                          height: 16,
                        )
                      : const Icon(
                          Icons.visibility_outlined,
                          size: 18,
                          color: AppColors.textPrimary,
                        ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Pink warning banner (nodes 145:574, 145:578, 145:545, 145:586)
            if (_showWarningBanner)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.dangerPinkBg,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppAssets.icWarningRed,
                      width: 16,
                      height: 16,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'You’re about to delete your account. this action cannot be undone. All data will be lost',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w300,
                          color: AppColors.textBlack,
                          height: 1.3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () => setState(() => _showWarningBanner = false),
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: SvgPicture.asset(
                          AppAssets.icCloseSmall,
                          width: 12,
                          height: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),

            // Action buttons: Delete & Close (node 145:634)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 92,
                  height: 34,
                  child: ElevatedButton(
                    onPressed: _handleDelete,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.dangerRed,
                      foregroundColor: AppColors.textWhite,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text(
                      'Delete',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                SizedBox(
                  width: 92,
                  height: 34,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.textWhite,
                      foregroundColor: AppColors.textPrimary,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
