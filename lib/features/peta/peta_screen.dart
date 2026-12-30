import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';
import '../banjir/banjir_screen.dart';
import '../kerumunan/kerumunan_screen.dart';

class _MapAreaItem {
  const _MapAreaItem({
    required this.label,
    required this.shortName,
    required this.status,
    required this.statusColor,
  });

  final String label;
  final String shortName;
  final String status;
  final Color statusColor;
}

/// Implements Figma `30-map semua` (collapsed map, node 897:1987) and
/// `31-mantau banjir detail` (expanded "Pantauan Hari Ini" sheet, node 936:2033).
/// Tapping a Banjir item opens `32-banjir detail` and tapping a Kerumunan item
/// opens `33-kerumunan detail`.
class PetaScreen extends StatefulWidget {
  const PetaScreen({
    super.key,
    required this.onNavTap,
  });

  final ValueChanged<int> onNavTap;

  @override
  State<PetaScreen> createState() => _PetaScreenState();
}

class _PetaScreenState extends State<PetaScreen> {
  static const List<_MapAreaItem> _banjirAreas = [
    _MapAreaItem(
      label: 'Cawang, Jakarta Timur',
      shortName: 'Cawang',
      status: 'SIAGA',
      statusColor: Color(0xFFC2281C),
    ),
    _MapAreaItem(
      label: 'Meruya Selatan, Jakarta Barat',
      shortName: 'Meruya Selatan',
      status: 'SIAGA',
      statusColor: Color(0xFFC2281C),
    ),
    _MapAreaItem(
      label: 'Kebon Jeruk, Jakarta Barat',
      shortName: 'Kebon Jeruk',
      status: 'SEDANG',
      statusColor: Color(0xFFF9D94A),
    ),
    _MapAreaItem(
      label: 'Daan Mogot, Jakarta Barat',
      shortName: 'Ciledug',
      status: 'SIAGA',
      statusColor: Color(0xFFC2281C),
    ),
    _MapAreaItem(
      label: 'Cengkareng, Jakarta Barat',
      shortName: 'Ciledug',
      status: 'NORMAL',
      statusColor: Color(0xFF4F983E),
    ),
  ];

  static const List<_MapAreaItem> _kerumunanAreas = [
    _MapAreaItem(
      label: 'DPR, Jakarta Pusat',
      shortName: 'DPR',
      status: 'RAMAI',
      statusColor: Color(0xFFC2281C),
    ),
    _MapAreaItem(
      label: 'Cawang, Jakarta Timur',
      shortName: 'Cawang',
      status: 'SEDANG',
      statusColor: Color(0xFFF9D94A),
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  bool _isExpanded = false;
  bool _showAllBanjir = false;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openBanjirDetail(String location) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BanjirScreen(
          onNavTap: widget.onNavTap,
          initialLocation: location,
          initiallyExpanded: true,
        ),
      ),
    );
  }

  void _openKerumunanDetail(String location) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => KerumunanScreen(
          onNavTap: widget.onNavTap,
          highlightedLocation: location,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredBanjir = _banjirAreas
        .where((e) => e.label.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    final visibleBanjir = _showAllBanjir || _query.isNotEmpty
        ? filteredBanjir
        : filteredBanjir.take(3).toList();

    final filteredKerumunan = _kerumunanAreas
        .where((e) => e.label.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: 'Peta',
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: Stack(
              children: [
                // Full Jakarta map with flood & crowd markers (node 897:2006)
                Positioned.fill(
                  child: InteractiveViewer(
                    minScale: 1.0,
                    maxScale: 3.0,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          AppAssets.petaJakarta,
                          fit: BoxFit.cover,
                        ),
                        // Marker 1: Daerah Banjir (node 936:2202)
                        Align(
                          alignment: const Alignment(-0.52, -0.04),
                          child: GestureDetector(
                            onTap: () => setState(() => _isExpanded = true),
                            child: const Icon(
                              Icons.location_on,
                              color: Color(0xFFD93829),
                              size: 32,
                            ),
                          ),
                        ),
                        // Marker 2: Daerah Kerumunan (node 936:2212)
                        Align(
                          alignment: const Alignment(-0.08, 0.16),
                          child: GestureDetector(
                            onTap: () => setState(() => _isExpanded = true),
                            child: const Icon(
                              Icons.location_on,
                              color: AppColors.primaryNavy,
                              size: 32,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Top floating pill search bar (node 897:2014)
                Positioned(
                  left: 34,
                  right: 34,
                  top: 20,
                  child: Container(
                    height: 41,
                    decoration: BoxDecoration(
                      color: AppColors.textWhite,
                      borderRadius: BorderRadius.circular(20.5),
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
                      onChanged: (v) {
                        setState(() {
                          _query = v;
                          if (v.isNotEmpty) _isExpanded = true;
                        });
                      },
                      style: const TextStyle(fontSize: 12),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        prefixIcon: Icon(
                          Icons.search,
                          size: 18,
                          color: AppColors.primarySlate,
                        ),
                        hintText: 'Search . . .',
                        hintStyle: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          letterSpacing: 3,
                          color: AppColors.textBlack,
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ),

                // Expandable bottom sheet: 30-map semua -> 31-Pantauan Hari Ini
                Align(
                  alignment: Alignment.bottomCenter,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOutCubic,
                    width: double.infinity,
                    height: _isExpanded ? 440 : 44,
                    decoration: const BoxDecoration(
                      color: AppColors.scaffoldBackground,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(26),
                        topRight: Radius.circular(26),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x33000000),
                          offset: Offset(0, -3),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        GestureDetector(
                          key: const Key('peta_sheet_handle'),
                          behavior: HitTestBehavior.opaque,
                          onTap: () =>
                              setState(() => _isExpanded = !_isExpanded),
                          onVerticalDragEnd: (details) {
                            if ((details.primaryVelocity ?? 0) < -100) {
                              setState(() => _isExpanded = true);
                            } else if ((details.primaryVelocity ?? 0) > 100) {
                              setState(() => _isExpanded = false);
                            }
                          },
                          child: SizedBox(
                            width: double.infinity,
                            height: 36,
                            child: Center(
                              child: Container(
                                width: 100,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: AppColors.bannerPlaceholder,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (_isExpanded)
                          Expanded(
                            child: SingleChildScrollView(
                              padding:
                                  const EdgeInsets.fromLTRB(28, 6, 28, 24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Center(
                                    child: Text(
                                      'Pantauan Hari Ini',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textHeading,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 22),

                                  // Daerah Banjir section (node 936:2243)
                                  const Text(
                                    'Daerah Banjir',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textHeading,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  ...visibleBanjir.map(
                                    (item) => _AreaStatusRow(
                                      item: item,
                                      onTap: () =>
                                          _openBanjirDetail(item.shortName),
                                    ),
                                  ),

                                  if (filteredBanjir.length > 3 &&
                                      _query.isEmpty)
                                    Center(
                                      child: TextButton(
                                        onPressed: () => setState(
                                          () =>
                                              _showAllBanjir = !_showAllBanjir,
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              _showAllBanjir
                                                  ? 'Tutup'
                                                  : 'Selengkapnya',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.primarySlate,
                                              ),
                                            ),
                                            Icon(
                                              _showAllBanjir
                                                  ? Icons.keyboard_arrow_up
                                                  : Icons.keyboard_arrow_down,
                                              size: 20,
                                              color: AppColors.primarySlate,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 14),

                                  // Daerah Kerumunan section (node 937:2268)
                                  const Text(
                                    'Daerah Kerumunan',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textHeading,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  ...filteredKerumunan.map(
                                    (item) => _AreaStatusRow(
                                      item: item,
                                      onTap: () =>
                                          _openKerumunanDetail(item.shortName),
                                    ),
                                  ),
                                ],
                              ),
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
        currentIndex: -1,
        onTap: widget.onNavTap,
      ),
    );
  }
}

class _AreaStatusRow extends StatelessWidget {
  const _AreaStatusRow({
    required this.item,
    required this.onTap,
  });

  final _MapAreaItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            Expanded(
              child: Text(
                item.label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textBlack,
                ),
              ),
            ),
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: item.statusColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            SizedBox(
              width: 58,
              child: Text(
                item.status,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
