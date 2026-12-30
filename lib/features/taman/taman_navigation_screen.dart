import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'taman_model.dart';

/// Implements Figma `39-start` (node 1023:2476): live turn-by-turn navigation
/// screen with top direction banner and bottom ETA card.
class TamanNavigationScreen extends StatelessWidget {
  const TamanNavigationScreen({
    super.key,
    required this.park,
    required this.transport,
    required this.onNavTap,
    this.avoidFlood = false,
  });

  final TamanItem park;
  final TamanTransportOption transport;
  final ValueChanged<int> onNavTap;
  final bool avoidFlood;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: park.name,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: Stack(
              children: [
                // Full-screen live turn-by-turn map (node 1069:2320)
                Positioned.fill(
                  child: InteractiveViewer(
                    minScale: 1.0,
                    maxScale: 2.5,
                    child: Image.asset(
                      AppAssets.tamanNavLive,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Floating top turn instruction card (node 1023:2458)
                Positioned(
                  top: 22,
                  left: 28,
                  right: 28,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryNavy,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.shadowColor,
                          offset: Offset(0, 4),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: AppColors.textWhite.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.turn_right_rounded,
                            color: AppColors.textWhite,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          '130 M',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textWhite,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          width: 1,
                          height: 28,
                          color: AppColors.textWhite.withValues(alpha: 0.35),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Dalam 130 Meter',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFD8E0EC),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                avoidFlood
                                    ? 'Belok Kanan (Hindari Banjir)'
                                    : 'Belok Kanan',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textWhite,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom rounded ETA summary card (node 1023:2488)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(24, 18, 24, 22),
                    decoration: const BoxDecoration(
                      color: AppColors.textWhite,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x33000000),
                          offset: Offset(0, -3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          transport.durationText,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          park.distanceText,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textHeading,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Sampai Pada ${transport.etaTime}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primarySlate,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: JirBottomNav(
        currentIndex: 0,
        onTap: onNavTap,
      ),
    );
  }
}
