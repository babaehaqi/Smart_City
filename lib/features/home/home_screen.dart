import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';

/// Implements Figma `3-home before login` (node 70:111).
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onLaporTap,
    required this.onCctvTap,
    required this.onChatbotTap,
    required this.onBanjirTap,
    required this.onKerumunanTap,
    required this.onPetaTap,
    required this.onTamanTap,
    required this.onCuacaTap,
    this.onFeatureTap,
  });

  final VoidCallback onLaporTap;
  final VoidCallback onCctvTap;
  final VoidCallback onChatbotTap;
  final VoidCallback onBanjirTap;
  final VoidCallback onKerumunanTap;
  final VoidCallback onPetaTap;
  final VoidCallback onTamanTap;
  final VoidCallback onCuacaTap;
  final ValueChanged<String>? onFeatureTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  static const List<_HomeMenuItem> _menuItems = [
    _HomeMenuItem(
      label: 'Banjir',
      assetPath: AppAssets.menuBanjir,
      iconSize: 26,
    ),
    _HomeMenuItem(
      label: 'Pantau\nKerumunan',
      assetPath: AppAssets.menuKerumunan,
      iconSize: 28,
    ),
    _HomeMenuItem(
      label: 'Taman',
      assetPath: AppAssets.menuTaman,
      iconSize: 26,
    ),
    _HomeMenuItem(
      label: 'Peta',
      assetPath: AppAssets.menuPeta,
      iconSize: 26,
    ),
    _HomeMenuItem(
      label: 'CCTV',
      assetPath: AppAssets.menuCctv,
      iconSize: 30,
    ),
    _HomeMenuItem(
      label: 'Cuaca',
      assetPath: AppAssets.menuCuaca,
      iconSize: 29,
    ),
    _HomeMenuItem(
      label: 'Lapor',
      assetPath: AppAssets.menuLapor,
      isSvg: true,
      iconSize: 26,
    ),
  ];

  static const List<String> _warnings = [
    'Curah Hujan Tinggi Berpotensi Banjir',
    'Aksi Demo Para Demonstran',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleMenuTap(String rawLabel) {
    final cleanLabel = rawLabel.replaceAll('\n', ' ');
    switch (cleanLabel) {
      case 'Lapor':
        widget.onLaporTap();
        return;
      case 'CCTV':
        widget.onCctvTap();
        return;
      case 'Banjir':
        widget.onBanjirTap();
        return;
      case 'Pantau Kerumunan':
        widget.onKerumunanTap();
        return;
      case 'Peta':
        widget.onPetaTap();
        return;
      case 'Taman':
        widget.onTamanTap();
        return;
      case 'Cuaca':
        widget.onCuacaTap();
        return;
    }
    if (widget.onFeatureTap != null) {
      widget.onFeatureTap!(cleanLabel);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Fitur $cleanLabel belum tersedia'),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredMenus = _query.isEmpty
        ? _menuItems
        : _menuItems
            .where((m) => m.label.toLowerCase().contains(_query.toLowerCase()))
            .toList();

    final filteredWarnings = _query.isEmpty
        ? _warnings
        : _warnings
            .where((w) => w.toLowerCase().contains(_query.toLowerCase()))
            .toList();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Curved navy header + Jakarta skyline banner + Weather badge
                _buildHeroHeader(context),
                const SizedBox(height: 18),

                // Pill search bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: _buildSearchBar(),
                ),
                const SizedBox(height: 28),

                // 7 circular menu icons (4 per row)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: _buildMenuGrid(filteredMenus),
                ),
                const SizedBox(height: 24),

                // Divider line
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.divider,
                  ),
                ),
                const SizedBox(height: 26),

                // Section title: Peringatan
                const Center(
                  child: Text(
                    'Peringatan',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textHeading,
                      height: 1.1,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Warning banners
                if (filteredWarnings.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: Text(
                        'Tidak ada peringatan yang cocok',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.primarySlate,
                        ),
                      ),
                    ),
                  )
                else
                  ...filteredWarnings.map(
                    (title) => Padding(
                      padding: const EdgeInsets.fromLTRB(30, 0, 30, 22),
                      child: _WarningCard(
                        title: title,
                        onTap: () => _handleMenuTap(title),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Floating chatbot robot mascot (bottom-right, node 151:464)
          Positioned(
            right: 18,
            bottom: 14,
            child: GestureDetector(
              key: const Key('home_chatbot_fab'),
              onTap: widget.onChatbotTap,
              child: const _RobotMascot(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroHeader(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final headerHeight = topInset + 250.0;

    return SizedBox(
      height: headerHeight + 56,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Navy curved header background (node 86:38)
          Container(
            height: headerHeight,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.primaryNavy,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(87),
                bottomRight: Radius.circular(87),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // White circular badge behind JIR logo (node 1950:8107 & 8105)
                      SizedBox(
                        width: 60,
                        height: 54,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                color: AppColors.textWhite,
                                shape: BoxShape.circle,
                              ),
                            ),
                            Image.asset(
                              AppAssets.splashLogoJir,
                              width: 58,
                              height: 52,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Text(
                        'APPLICATION',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textWhite,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Jakarta skyline hero card overlapping curved bottom edge (node 70:142)
          Positioned(
            left: 28,
            right: 28,
            top: topInset + 96,
            height: 198,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    AppAssets.homeJakarta,
                    fit: BoxFit.cover,
                    alignment: Alignment.bottomCenter,
                  ),
                  // Dark glass weather badge (bottom-left, nodes 71:65 & 71:66)
                  Positioned(
                    left: 8,
                    bottom: 8,
                    child: GestureDetector(
                      onTap: widget.onCuacaTap,
                      child: Container(
                      width: 124,
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Center(
                            child: Image.asset(
                              AppAssets.homeWeather,
                              width: 50,
                              height: 37,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Cerah Berawan',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textWhite,
                              height: 1.15,
                            ),
                          ),
                          const Text(
                            '32°',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textWhite,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Jakarta Barat',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textWhite,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.searchFill,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowColor,
            offset: Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _query = value),
        style: const TextStyle(
          fontSize: 13,
          color: AppColors.textPrimary,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 28, vertical: 11),
          hintText: 'Search . . .',
          hintStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w300,
            fontStyle: FontStyle.italic,
            letterSpacing: 4,
            color: AppColors.textBlack,
          ),
          suffixIcon: _query.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildMenuGrid(List<_HomeMenuItem> items) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 36) / 4;
        return Wrap(
          spacing: 12,
          runSpacing: 18,
          children: items.map((item) {
            return SizedBox(
              width: itemWidth,
              child: GestureDetector(
                onTap: () => _handleMenuTap(item.label),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 57,
                      height: 57,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFFF3F6F9), Color(0xFFE5EAEF)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadowColor,
                            offset: Offset(0, 4),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Center(
                        child: item.isSvg
                            ? SvgPicture.asset(
                                item.assetPath,
                                width: item.iconSize,
                                height: item.iconSize,
                              )
                            : Image.asset(
                                item.assetPath,
                                width: item.iconSize,
                                height: item.iconSize,
                                fit: BoxFit.contain,
                              ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primarySlate,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _HomeMenuItem {
  const _HomeMenuItem({
    required this.label,
    required this.assetPath,
    this.isSvg = false,
    this.iconSize = 26,
  });

  final String label;
  final String assetPath;
  final bool isSvg;
  final double iconSize;
}

class _WarningCard extends StatelessWidget {
  const _WarningCard({
    required this.title,
    required this.onTap,
  });

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 70,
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
            // Exact Figma crop of home_warn.png so the red triangle fills 38x32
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
                title,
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
    );
  }
}

class _RobotMascot extends StatelessWidget {
  const _RobotMascot();

  @override
  Widget build(BuildContext context) {
    // Replicates Figma crop of home_robot.png (59x72 box)
    return SizedBox(
      width: 60,
      height: 72,
      child: ClipRect(
        child: OverflowBox(
          maxWidth: 60 * 2.98,
          maxHeight: 72 * 1.83,
          alignment: const Alignment(0, -0.05),
          child: Image.asset(
            AppAssets.homeRobot,
            width: 60 * 2.98,
            height: 72 * 1.83,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
