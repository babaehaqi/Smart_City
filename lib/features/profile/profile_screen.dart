import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';

/// Implements Figma `6-profile after login` (node 119:188).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.authState,
    required this.onSettingsTap,
    required this.onLogoutTap,
    this.onInfoMenuTap,
  });

  final AppAuthState authState;
  final VoidCallback onSettingsTap;
  final VoidCallback onLogoutTap;
  final ValueChanged<String>? onInfoMenuTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildCurvedHeader(context),
            const SizedBox(height: 54),

            // Menu items (node 145:475)
            _ProfileMenuRow(
              iconPath: AppAssets.icSettings,
              iconSize: 30,
              label: 'Settings',
              onTap: onSettingsTap,
            ),
            _ProfileMenuRow(
              iconPath: AppAssets.icAbout,
              iconSize: 30,
              label: 'About JIR',
              onTap: () => _handleInfoTap(context, 'About JIR'),
            ),
            _ProfileMenuRow(
              iconPath: AppAssets.icPrivacy,
              iconSize: 31,
              label: 'Privacy Policy',
              onTap: () => _handleInfoTap(context, 'Privacy Policy'),
            ),
            _ProfileMenuRow(
              iconPath: AppAssets.icTerms,
              iconSize: 32,
              label: 'Terms Of Service',
              onTap: () => _handleInfoTap(context, 'Terms Of Service'),
            ),
            _ProfileMenuRow(
              iconPath: AppAssets.icLogout,
              iconSize: 32,
              label: 'Logout',
              showDivider: false,
              onTap: onLogoutTap,
            ),
          ],
        ),
      ),
    );
  }

  void _handleInfoTap(BuildContext context, String label) {
    if (onInfoMenuTap != null) {
      onInfoMenuTap!(label);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Halaman $label belum tersedia'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Widget _buildCurvedHeader(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final sx = width / 402.0;
        final topInset = MediaQuery.paddingOf(context).top;

        return SizedBox(
          height: 270 + topInset * 0.4,
          width: width,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Curved blue wave vector background (node 120:335)
              Positioned(
                left: -44 * sx,
                top: -76 + topInset * 0.3,
                width: 601 * sx,
                height: 320,
                child: SvgPicture.asset(
                  AppAssets.profileBannerMask,
                  fit: BoxFit.fill,
                ),
              ),

              // Abstract marble wave texture overlay (node 130:189)
              Positioned(
                left: -142 * sx,
                top: -90 + topInset * 0.3,
                width: 678 * sx,
                height: 380,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 0.42,
                    child: Image.asset(
                      AppAssets.profileBannerBg,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              // Greeting text + Email (nodes 119:215 & 119:216)
              Positioned(
                left: 23,
                top: 96 + topInset * 0.5,
                right: 196,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, ${authState.username} !',
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textWhite,
                        height: 1.15,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      authState.email,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textWhite,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Circular avatar with white ring border (nodes 145:391 & 119:212)
              Positioned(
                right: 14,
                top: 70 + topInset * 0.5,
                child: Container(
                  width: 170,
                  height: 170,
                  decoration: const BoxDecoration(
                    color: AppColors.textWhite,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(6),
                  child: ClipOval(
                    child: Image.asset(
                      AppAssets.profileAvatar,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({
    required this.iconPath,
    required this.iconSize,
    required this.label,
    required this.onTap,
    this.showDivider = true,
  });

  final String iconPath;
  final double iconSize;
  final String label;
  final VoidCallback onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 15),
            child: Row(
              children: [
                SizedBox(
                  width: 34,
                  height: 34,
                  child: Center(
                    child: SvgPicture.asset(
                      iconPath,
                      width: iconSize,
                      height: iconSize,
                    ),
                  ),
                ),
                const SizedBox(width: 28),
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
              ],
            ),
          ),
        ),
        if (showDivider)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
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
