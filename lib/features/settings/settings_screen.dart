import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'delete_account_dialog.dart';

/// Implements Figma `7-setting` (node 119:255) and triggers `8-delete acc`
/// modal overlay as well as `9-change password`.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.authState,
    required this.onChangePasswordTap,
    required this.onAccountDeleted,
    required this.onNavTap,
  });

  final AppAuthState authState;
  final VoidCallback onChangePasswordTap;
  final VoidCallback onAccountDeleted;
  final ValueChanged<int> onNavTap;

  Future<void> _openDeleteAccountModal(BuildContext context) async {
    final deleted = await showDeleteAccountDialog(
      context: context,
      authState: authState,
    );
    if (deleted == true) {
      onAccountDeleted();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: 'Settings',
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 32),
              children: [
                // Delete Account row (nodes 130:191, 130:206)
                _SettingItemRow(
                  iconPath: AppAssets.icDeleteAcc,
                  label: 'Delete Account',
                  onTap: () => _openDeleteAccountModal(context),
                ),

                // Change Password row (nodes 130:209, 130:208, 130:218)
                _SettingItemRow(
                  iconPath: AppAssets.icChangePassword,
                  label: 'Change Password',
                  showChevron: true,
                  onTap: onChangePasswordTap,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: JirBottomNav(
        currentIndex: 3,
        onTap: onNavTap,
      ),
    );
  }
}

class _SettingItemRow extends StatelessWidget {
  const _SettingItemRow({
    required this.iconPath,
    required this.label,
    required this.onTap,
    this.showChevron = false,
  });

  final String iconPath;
  final String label;
  final VoidCallback onTap;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 20),
            child: Row(
              children: [
                SizedBox(
                  width: 28,
                  height: 28,
                  child: Center(
                    child: SvgPicture.asset(
                      iconPath,
                      width: 27,
                      height: 26,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.menuNavy,
                    ),
                  ),
                ),
                if (showChevron)
                  Transform.flip(
                    flipX: true,
                    child: SvgPicture.asset(
                      AppAssets.icChevronRight,
                      width: 14,
                      height: 22,
                    ),
                  ),
              ],
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 19),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppColors.divider,
          ),
        ),
      ],
    );
  }
}
