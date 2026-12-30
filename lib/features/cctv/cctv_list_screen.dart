import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'cctv_detail_screen.dart';

class _CctvLocation {
  const _CctvLocation({
    required this.name,
    required this.thumbnailAsset,
    this.warningMessage,
  });

  final String name;
  final String thumbnailAsset;
  final String? warningMessage;
}

/// Implements Figma `24-fitur cctv` (node 504:1150).
class CctvListScreen extends StatelessWidget {
  const CctvListScreen({
    super.key,
    required this.onNavTap,
  });

  final ValueChanged<int> onNavTap;

  static const List<_CctvLocation> _locations = [
    _CctvLocation(
      name: 'Bundaran HI',
      thumbnailAsset: AppAssets.cctvBundaranHi,
    ),
    _CctvLocation(
      name: 'Monumen Nasional',
      thumbnailAsset: AppAssets.cctvMonas,
      warningMessage: 'Aksi Demo Para Demonstran',
    ),
  ];

  void _openDetail(BuildContext context, _CctvLocation location) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CctvDetailScreen(
          locationName: location.name,
          warningMessage: location.warningMessage,
          onNavTap: onNavTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: 'CCTV',
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(30, 36, 30, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Traffic map hero image (342 x 204, rounded 20, node 504:1181)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      height: 204,
                      width: double.infinity,
                      child: Image.asset(
                        AppAssets.cctvMapJakarta,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 44),

                  // Heading: Ayo Pantau ! (node 504:1180)
                  const Text(
                    'Ayo Pantau !',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 26),

                  // 2-column CCTV location cards (Bundaran HI & Monumen Nasional)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _CctvLocationCard(
                          location: _locations[0],
                          onTap: () => _openDetail(context, _locations[0]),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _CctvLocationCard(
                          location: _locations[1],
                          onTap: () => _openDetail(context, _locations[1]),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: JirBottomNav(
        currentIndex: -1,
        onTap: onNavTap,
      ),
    );
  }
}

class _CctvLocationCard extends StatelessWidget {
  const _CctvLocationCard({
    required this.location,
    required this.onTap,
  });

  final _CctvLocation location;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 92,
              width: double.infinity,
              color: AppColors.bannerPlaceholder,
              child: Image.asset(
                location.thumbnailAsset,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            location.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textHeading,
            ),
          ),
        ],
      ),
    );
  }
}
