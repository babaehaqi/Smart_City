import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';

enum _CrowdStatus { ramai, sedang, sepi }

class _CrowdItem {
  const _CrowdItem({
    required this.location,
    required this.peopleCount,
    required this.status,
  });

  final String location;
  final String peopleCount;
  final _CrowdStatus status;
}

/// Implements Figma `29-fitur kerumunan` (node 435:1402) and
/// `33-kerumunan detail` (node 939:2570).
class KerumunanScreen extends StatelessWidget {
  const KerumunanScreen({
    super.key,
    required this.onNavTap,
    this.highlightedLocation,
  });

  final ValueChanged<int> onNavTap;
  final String? highlightedLocation;

  static const List<_CrowdItem> _todayItems = [
    _CrowdItem(
      location: 'Gedung DPR',
      peopleCount: '2.500 Orang',
      status: _CrowdStatus.ramai,
    ),
    _CrowdItem(
      location: 'GBK',
      peopleCount: '1.300 Orang',
      status: _CrowdStatus.sedang,
    ),
    _CrowdItem(
      location: 'Bundaran HI',
      peopleCount: '700 Orang',
      status: _CrowdStatus.sepi,
    ),
  ];

  static const List<_CrowdItem> _yesterdayItems = [
    _CrowdItem(
      location: 'GBK',
      peopleCount: '2.300 Orang',
      status: _CrowdStatus.ramai,
    ),
    _CrowdItem(
      location: 'Bundaran HI',
      peopleCount: '1.700 Orang',
      status: _CrowdStatus.sedang,
    ),
    _CrowdItem(
      location: 'Gedung DPR',
      peopleCount: '500 Orang',
      status: _CrowdStatus.sepi,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: 'Pantau Kerumunan',
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Map card (336 x 165, border #355469, rounded 20, node 637:1912)
                  Container(
                    height: 166,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.primarySlate,
                        width: 1,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      AppAssets.cctvMapJakarta,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Heading: Level Kerumunan (node 435:1209)
                  const Text(
                    'Level Kerumunan',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Section 1: Kerumunan hari ini (node 637:1969)
                  const Text(
                    'Kerumunan hari ini',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ..._todayItems.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _CrowdRow(
                        item: item,
                        isHighlighted: highlightedLocation != null &&
                            item.location
                                .toLowerCase()
                                .contains(highlightedLocation!.toLowerCase()),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Section 2: Kerumunan kemarin (node 637:1971)
                  const Text(
                    'Kerumunan kemarin',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ..._yesterdayItems.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _CrowdRow(item: item),
                    ),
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

class _CrowdRow extends StatelessWidget {
  const _CrowdRow({
    required this.item,
    this.isHighlighted = false,
  });

  final _CrowdItem item;
  final bool isHighlighted;

  Color get _dotColor {
    switch (item.status) {
      case _CrowdStatus.ramai:
        return const Color(0xFFC2281C);
      case _CrowdStatus.sedang:
        return const Color(0xFFF9D94A);
      case _CrowdStatus.sepi:
        return const Color(0xFF4F983E);
    }
  }

  String get _statusLabel {
    switch (item.status) {
      case _CrowdStatus.ramai:
        return 'Ramai';
      case _CrowdStatus.sedang:
        return 'Sedang';
      case _CrowdStatus.sepi:
        return 'Sepi';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: isHighlighted
          ? const EdgeInsets.symmetric(horizontal: 8, vertical: 6)
          : EdgeInsets.zero,
      decoration: isHighlighted
          ? BoxDecoration(
              color: const Color(0xFFE7EEFD),
              borderRadius: BorderRadius.circular(10),
            )
          : null,
      child: Row(
        children: [
          // 48x48 rounded icon box (#F0F2F5)
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F2F5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Image.asset(
                AppAssets.icKerumunanPin,
                width: 22,
                height: 22,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Location name + status dot & label
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.location,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textHeading,
                        ),
                      ),
                    ),
                    Text(
                      item.peopleCount,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textHeading,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: _dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      _statusLabel,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primarySlate,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
