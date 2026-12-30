import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';

/// Shared bottom navigation bar matching the Figma JIR design:
/// Home, Aktivitas, Notifikasi, Profil.
/// Pass [currentIndex] as -1 when no tab is highlighted (e.g. Lapor screen).
class JirBottomNav extends StatelessWidget {
  const JirBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.scaffoldBackground,
        border: Border(
          top: BorderSide(color: AppColors.divider, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              _NavItem(
                label: 'Home',
                iconPath: currentIndex == 0
                    ? AppAssets.navHomeActive
                    : AppAssets.navHomeInactive,
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavItem(
                label: 'Aktivitas',
                iconPath: AppAssets.navActivity,
                isActive: currentIndex == 1,
                tintActive: true,
                onTap: () => onTap(1),
              ),
              _NavItem(
                label: 'Notifikasi',
                iconPath: AppAssets.navNotif,
                isActive: currentIndex == 2,
                tintActive: true,
                onTap: () => onTap(2),
              ),
              _NavItem(
                label: 'Profil',
                iconPath: currentIndex == 3
                    ? AppAssets.navProfileActive
                    : AppAssets.navProfileInactive,
                isActive: currentIndex == 3,
                onTap: () => onTap(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.iconPath,
    required this.isActive,
    required this.onTap,
    this.tintActive = false,
  });

  final String label;
  final String iconPath;
  final bool isActive;
  final bool tintActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              iconPath,
              width: 24,
              height: 24,
              colorFilter: tintActive && isActive
                  ? const ColorFilter.mode(
                      AppColors.accentOrange,
                      BlendMode.srcIn,
                    )
                  : null,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: AppColors.textBlack,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
