import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';

/// Implements Figma `25-cctv detail` (node 506:1451, e.g. Bundaran HI) and
/// `26-cctv detail warning` (node 506:1575, e.g. Monumen Nasional with
/// bottom yellow "Aksi Demo Para Demonstran" alert card).
class CctvDetailScreen extends StatelessWidget {
  const CctvDetailScreen({
    super.key,
    required this.locationName,
    required this.onNavTap,
    this.warningMessage,
  });

  final String locationName;
  final ValueChanged<int> onNavTap;
  final String? warningMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: locationName,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(30, 28, 30, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _CameraFeedCard(
                    dateLabel: '20/12/2024',
                    cameraLabel: 'CAM 01',
                  ),
                  const SizedBox(height: 36),
                  const _CameraFeedCard(
                    dateLabel: '20/12/2024',
                    cameraLabel: 'CAM 02',
                  ),

                  // Optional yellow alert banner (26-cctv detail warning, node 506:1665)
                  if (warningMessage != null) ...[
                    const SizedBox(height: 32),
                    Container(
                      height: 73,
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      decoration: const BoxDecoration(
                        color: AppColors.warningYellow,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadowColor,
                            offset: Offset(0, 4),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 38,
                            height: 32,
                            child: ClipRect(
                              child: OverflowBox(
                                maxWidth: 38 * 3.32,
                                maxHeight: 32 * 2.22,
                                alignment: Alignment.center,
                                child: Image.asset(
                                  AppAssets.homeWarn,
                                  width: 38 * 3.32,
                                  height: 32 * 2.22,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              warningMessage!,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textBlack,
                                height: 1.2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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

class _CameraFeedCard extends StatelessWidget {
  const _CameraFeedCard({
    required this.dateLabel,
    required this.cameraLabel,
  });

  final String dateLabel;
  final String cameraLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            dateLabel,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textHeading,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 161,
              width: double.infinity,
              child: Image.asset(
                AppAssets.cctvFeedLive,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              cameraLabel,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.textHeading,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
