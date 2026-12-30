import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'taman_detail_screen.dart';
import 'taman_map_screen.dart';
import 'taman_model.dart';

/// Implements Figma `34-fitur taman` (node 442:1487).
class TamanHomeScreen extends StatefulWidget {
  const TamanHomeScreen({
    super.key,
    required this.onNavTap,
  });

  final ValueChanged<int> onNavTap;

  @override
  State<TamanHomeScreen> createState() => _TamanHomeScreenState();
}

class _TamanHomeScreenState extends State<TamanHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openParkDetail(TamanItem park) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TamanDetailScreen(
          park: park,
          onNavTap: widget.onNavTap,
        ),
      ),
    );
  }

  void _openParkMap(TamanItem park) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TamanMapScreen(
          park: park,
          onNavTap: widget.onNavTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _query.trim().toLowerCase();
    final nearestParks = TamanCatalog.parks
        .where((p) => p.isNearest)
        .where(
          (p) =>
              normalizedQuery.isEmpty ||
              p.name.toLowerCase().contains(normalizedQuery) ||
              p.cityLabel.toLowerCase().contains(normalizedQuery),
        )
        .toList();
    final otherParks = TamanCatalog.parks
        .where((p) => !p.isNearest)
        .where(
          (p) =>
              normalizedQuery.isEmpty ||
              p.name.toLowerCase().contains(normalizedQuery) ||
              p.cityLabel.toLowerCase().contains(normalizedQuery),
        )
        .toList();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Illustrated green park hero banner + GoGreen title + Search bar
            _buildHeroBanner(context),
            const SizedBox(height: 18),

            // "Yuk, Cari Udara Segar" location card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildCurrentLocationCard(),
            ),
            const SizedBox(height: 24),

            // "Rekomendasi Taman Terdekat"
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Rekomendasi Taman Terdekat',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
              ),
            ),
            const SizedBox(height: 16),

            if (nearestParks.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Text(
                  'Taman terdekat tidak ditemukan',
                  style: TextStyle(fontSize: 12, color: AppColors.primarySlate),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: nearestParks.map((park) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: _NearestParkTile(
                          park: park,
                          onTap: () => _openParkDetail(park),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            const SizedBox(height: 24),

            // "Rekomendasi Taman Lainnya"
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Rekomendasi Taman Lainnya',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
              ),
            ),
            const SizedBox(height: 14),

            if (otherParks.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Text(
                  'Taman lainnya tidak ditemukan',
                  style: TextStyle(fontSize: 12, color: AppColors.primarySlate),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: otherParks
                      .map(
                        (park) => Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: _OtherParkCard(
                            park: park,
                            onTap: () => _openParkDetail(park),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: JirBottomNav(
        currentIndex: 0,
        onTap: widget.onNavTap,
      ),
    );
  }

  Widget _buildHeroBanner(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: topInset + 220,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppAssets.tamanHeroBanner,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
          // Subtle top gradient for crisp GoGreen title legibility
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.25),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.12),
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
            ),
          ),

          // Back button + GoGreen title
          Positioned(
            top: topInset + 14,
            left: 16,
            right: 16,
            child: Row(
              children: [
                InkWell(
                  key: const Key('taman_home_back'),
                  onTap: () => Navigator.of(context).maybePop(),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.textWhite.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      'GoGreen',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textWhite,
                        shadows: [
                          Shadow(
                            color: Color(0x55000000),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
          ),

          // Floating pill search bar (node 444:1580)
          Positioned(
            left: 24,
            right: 24,
            bottom: 14,
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.textWhite.withValues(alpha: 0.96),
                borderRadius: BorderRadius.circular(21),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadowColor,
                    offset: Offset(0, 4),
                    blurRadius: 6,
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
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 20,
                    color: AppColors.primaryNavy,
                  ),
                  hintText: 'Search . . .',
                  hintStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    fontStyle: FontStyle.italic,
                    letterSpacing: 3,
                    color: AppColors.textPrimary,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 11),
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
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentLocationCard() {
    final defaultPark = TamanCatalog.parks.first;
    return GestureDetector(
      onTap: () => _openParkMap(defaultPark),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.textWhite,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              offset: Offset(0, 3),
              blurRadius: 8,
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header strip: Yuk, Cari Udara Segar (node 593:1928)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: const Color(0xFFEDF2F7),
              child: const Row(
                children: [
                  Icon(
                    Icons.eco_rounded,
                    size: 16,
                    color: Color(0xFF4F983E),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Yuk, Cari Udara Segar',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textHeading,
                    ),
                  ),
                ],
              ),
            ),

            // Body: mini traffic map + navy address pill (nodes 593:1912, 448:1590, 593:1910)
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            height: 58,
                            child: Image.asset(
                              AppAssets.cctvMapJakarta,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryNavy,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 14,
                                color: AppColors.textWhite,
                              ),
                              SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Jl. Raya, No.12, Meruya Selatan',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textWhite,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Taman Terdekat',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Taman Cattleya hanya 780 m dari lokasimu.',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.primarySlate,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE7F4E4),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Buka Peta',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2E6B24),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NearestParkTile extends StatelessWidget {
  const _NearestParkTile({
    required this.park,
    required this.onTap,
  });

  final TamanItem park;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x33000000),
                  offset: Offset(0, 3),
                  blurRadius: 6,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                park.imageAsset,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${park.name} (${park.shortDistanceLabel})',
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textHeading,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}

class _OtherParkCard extends StatelessWidget {
  const _OtherParkCard({
    required this.park,
    required this.onTap,
  });

  final TamanItem park;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.textWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE6E9EE)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x18000000),
              offset: Offset(0, 2),
              blurRadius: 6,
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 76,
                height: 58,
                child: Image.asset(
                  park.imageAsset,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    park.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: AppColors.primarySlate,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          '${park.cityLabel} • ${park.shortDistanceLabel}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.primarySlate,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.primaryNavy,
            ),
          ],
        ),
      ),
    );
  }
}
