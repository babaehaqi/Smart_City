import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Displays Figma `13-logout` (node 145:392) as a modal confirmation overlay
/// over `6-profile after login`.
Future<bool?> showLogoutDialog({required BuildContext context}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierColor: AppColors.modalOverlay,
    builder: (context) => const LogoutDialog(),
  );
}

/// Implements Figma `13-logout` card (node 137:355).
class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  static const Color _buttonNavy = Color(0xFF4B5C82);
  static const Color _logoutTextNavy = Color(0xFF46567A);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 52),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 286),
        padding: const EdgeInsets.fromLTRB(36, 28, 36, 26),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title: Log Out? (node 137:345)
            const Text(
              'Log Out?',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 6),

            // Message (node 137:353)
            const Text(
              'Are you sure want to logout?',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300,
                color: AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 18),

            // Buttons row: Cancel (filled) & Log Out (outlined)
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 34,
                    decoration: BoxDecoration(
                      color: _buttonNavy,
                      borderRadius: BorderRadius.circular(4),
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
                        onTap: () => Navigator.of(context).pop(false),
                        borderRadius: BorderRadius.circular(4),
                        child: const Center(
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textWhite,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    height: 34,
                    decoration: BoxDecoration(
                      color: AppColors.textWhite,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: _buttonNavy,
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
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => Navigator.of(context).pop(true),
                        borderRadius: BorderRadius.circular(4),
                        child: const Center(
                          child: Text(
                            'Log Out',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: _logoutTextNavy,
                            ),
                          ),
                        ),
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
