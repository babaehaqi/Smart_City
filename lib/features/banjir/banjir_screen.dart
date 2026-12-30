import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';

class BanjirLocationData {
  const BanjirLocationData({
    required this.location,
    required this.siagaLevel,
    required this.waterHeightCm,
    required this.timestamp,
    required this.series,
    required this.pinAlignment,
  });

  final String location;
  final String siagaLevel;
  final int waterHeightCm;
  final String timestamp;
  final List<double> series;
  final Alignment pinAlignment;
}

/// Implements Figma `27- fitur Mantau Banjir` (collapsed map view, node 280:908),
/// `28-mantau banjir detail` (expanded Ciledug detail, node 637:2013), and
/// `32-banjir detail` (expanded Cawang detail, node 939:2407).
class BanjirScreen extends StatefulWidget {
  const BanjirScreen({
    super.key,
    required this.onNavTap,
    this.initialLocation = 'Ciledug',
    this.initiallyExpanded = false,
  });

  final ValueChanged<int> onNavTap;
  final String initialLocation;
  final bool initiallyExpanded;

  @override
  State<BanjirScreen> createState() => _BanjirScreenState();
}

class _BanjirScreenState extends State<BanjirScreen> {
  static const List<BanjirLocationData> _locations = [
    BanjirLocationData(
      location: 'Ciledug',
      siagaLevel: 'III',
      waterHeightCm: 180,
      timestamp: '15:28 WIB, 30 Januari 2025',
      series: [210, 280, 340, 420, 390, 510, 620, 580, 740, 820],
      pinAlignment: Alignment(-0.55, 0.15),
    ),
    BanjirLocationData(
      location: 'Cawang',
      siagaLevel: 'III',
      waterHeightCm: 180,
      timestamp: '15:28 WIB, 30 Januari 2025',
      series: [190, 250, 310, 380, 460, 540, 590, 680, 760, 810],
      pinAlignment: Alignment(0.32, 0.22),
    ),
    BanjirLocationData(
      location: 'Meruya Selatan',
      siagaLevel: 'III',
      waterHeightCm: 155,
      timestamp: '15:25 WIB, 30 Januari 2025',
      series: [150, 200, 260, 310, 350, 420, 480, 520, 600, 640],
      pinAlignment: Alignment(-0.42, -0.10),
    ),
    BanjirLocationData(
      location: 'Kebon Jeruk',
      siagaLevel: 'II',
      waterHeightCm: 95,
      timestamp: '15:20 WIB, 30 Januari 2025',
      series: [120, 140, 190, 220, 260, 290, 310, 350, 390, 420],
      pinAlignment: Alignment(-0.30, -0.25),
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  late bool _isExpanded;
  late BanjirLocationData _selected;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _selected = _locations.firstWhere(
      (loc) =>
          loc.location.toLowerCase() == widget.initialLocation.toLowerCase(),
      orElse: () => _locations.first,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _selectLocation(BanjirLocationData data) {
    setState(() {
      _selected = data;
      _isExpanded = true;
    });
  }

  void _handleSearch(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return;
    final match = _locations.where(
      (loc) => loc.location.toLowerCase().contains(q),
    );
    if (match.isNotEmpty) {
      _selectLocation(match.first);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: 'Banjir',
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: Stack(
              children: [
                // Interactive Jakarta Map (node 325:963)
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
                        // Interactive flood pins
                        ..._locations.map(
                          (loc) => Align(
                            alignment: loc.pinAlignment,
                            child: GestureDetector(
                              onTap: () => _selectLocation(loc),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _selected.location == loc.location
                                          ? AppColors.primaryNavy
                                          : AppColors.textWhite,
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: AppColors.shadowColor,
                                          blurRadius: 4,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      loc.location,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color:
                                            _selected.location == loc.location
                                                ? AppColors.textWhite
                                                : AppColors.primaryNavy,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.location_on,
                                    color: Color(0xFFD93829),
                                    size: 28,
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

                // Floating Search Bar + Circular Action Button (nodes 637:2008 & 325:966)
                Positioned(
                  left: 24,
                  right: 24,
                  top: 18,
                  child: Row(
                    children: [
                      Expanded(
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
                            onSubmitted: _handleSearch,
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
                                letterSpacing: 2.5,
                                color: AppColors.textBlack,
                              ),
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      GestureDetector(
                        key: const Key('banjir_toggle_sheet_fab'),
                        onTap: () => setState(() => _isExpanded = !_isExpanded),
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: const BoxDecoration(
                            color: AppColors.textWhite,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.shadowColor,
                                offset: Offset(0, 4),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Image.asset(
                              AppAssets.icMapLocationPin,
                              width: 28,
                              height: 28,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Expandable Bottom Detail Sheet (27 collapsed -> 28/32 expanded)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOutCubic,
                    width: double.infinity,
                    height: _isExpanded ? 470 : 44,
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
                        // Drag handle (node 637:2071 / 326:968)
                        GestureDetector(
                          key: const Key('banjir_sheet_handle'),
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
                                height: 9,
                                decoration: BoxDecoration(
                                  color: AppColors.bannerPlaceholder,
                                  borderRadius: BorderRadius.circular(4.5),
                                ),
                              ),
                            ),
                          ),
                        ),

                        if (_isExpanded)
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(18, 6, 18, 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Header: Banjir Hari Ini + Timestamp
                                  Row(
                                    children: [
                                      const Text(
                                        'Banjir Hari Ini',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.textHeading,
                                        ),
                                      ),
                                      const Spacer(),
                                      const Icon(
                                        Icons.access_time,
                                        size: 13,
                                        color: AppColors.primarySlate,
                                      ),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          'Waktu : ${_selected.timestamp}',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.primarySlate,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 18),

                                  // 3 Metric items: Siaga, Tinggi Air, Lokasi
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _BanjirMetricItem(
                                          iconAsset: AppAssets.banjirIcSiaga,
                                          label: 'Siaga',
                                          value: _selected.siagaLevel,
                                        ),
                                      ),
                                      Expanded(
                                        child: _BanjirMetricItem(
                                          iconAsset: AppAssets.banjirIcTinggi,
                                          label: 'Tinggi Air',
                                          value:
                                              '${_selected.waterHeightCm} cm',
                                        ),
                                      ),
                                      Expanded(
                                        child: _BanjirMetricItem(
                                          iconAsset: AppAssets.banjirIcLokasi,
                                          label: 'Lokasi',
                                          value: _selected.location,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 22),

                                  // Chart Card (node 809:1961)
                                  Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE7EEFD),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: AppColors.primaryNavy,
                                        width: 1,
                                      ),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Container(
                                          height: 40,
                                          color: AppColors.primaryNavy,
                                          alignment: Alignment.center,
                                          child: const Text(
                                            'Perubahan Ketinggian Air',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textWhite,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        Container(
                                          margin: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                          ),
                                          padding: const EdgeInsets.fromLTRB(
                                            8,
                                            10,
                                            12,
                                            8,
                                          ),
                                          height: 162,
                                          decoration: BoxDecoration(
                                            color: AppColors.textWhite,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: CustomPaint(
                                            painter: _WaterLevelChartPainter(
                                              values: _selected.series,
                                            ),
                                            size: Size.infinite,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            14,
                                            12,
                                            14,
                                            14,
                                          ),
                                          child: Text(
                                            'Tinggi air saat ini berada di ${_selected.waterHeightCm} cm, meningkat dibandingkan 2 jam terakhir\nGenangan (≤ 30 cm)   Banjir (> 30 cm)',
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.textHeading,
                                              height: 1.4,
                                            ),
                                          ),
                                        ),
                                      ],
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

class _BanjirMetricItem extends StatelessWidget {
  const _BanjirMetricItem({
    required this.iconAsset,
    required this.label,
    required this.value,
  });

  final String iconAsset;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          iconAsset,
          width: 38,
          height: 38,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primarySlate,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WaterLevelChartPainter extends CustomPainter {
  const _WaterLevelChartPainter({required this.values});

  final List<double> values;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 32.0;
    const bottomPad = 20.0;
    const topPad = 6.0;
    const rightPad = 6.0;

    final chartW = size.width - leftPad - rightPad;
    final chartH = size.height - topPad - bottomPad;
    if (chartW <= 0 || chartH <= 0 || values.length < 2) return;

    final gridPaint = Paint()
      ..color = const Color(0xFFE0E6F0)
      ..strokeWidth = 1;

    final axisStyle = const TextStyle(
      fontSize: 9,
      color: Color(0xFF5A6577),
    );

    // Horizontal grid + Y labels (0, 250, 500, 750, 1000)
    const yLabels = [0, 250, 500, 750, 1000];
    for (var i = 0; i < yLabels.length; i++) {
      final y = topPad + chartH - (chartH * i / (yLabels.length - 1));
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(leftPad + chartW, y),
        gridPaint,
      );
      final tp = TextPainter(
        text: TextSpan(text: '${yLabels[i]}', style: axisStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPad - tp.width - 5, y - tp.height / 2));
    }

    // X labels (0..9)
    for (var i = 0; i < values.length; i++) {
      final x = leftPad + chartW * i / (values.length - 1);
      final tp = TextPainter(
        text: TextSpan(text: '$i', style: axisStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(x - tp.width / 2, topPad + chartH + 4));
    }

    // Build line & area paths
    final linePath = Path();
    final areaPath = Path();
    for (var i = 0; i < values.length; i++) {
      final x = leftPad + chartW * i / (values.length - 1);
      final normalized = (values[i] / 1000.0).clamp(0.0, 1.0);
      final y = topPad + chartH * (1 - normalized);
      if (i == 0) {
        linePath.moveTo(x, y);
        areaPath.moveTo(x, topPad + chartH);
        areaPath.lineTo(x, y);
      } else {
        linePath.lineTo(x, y);
        areaPath.lineTo(x, y);
      }
    }
    areaPath.lineTo(leftPad + chartW, topPad + chartH);
    areaPath.close();

    final areaPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF45557B).withValues(alpha: 0.35),
          const Color(0xFF45557B).withValues(alpha: 0.03),
        ],
      ).createShader(Rect.fromLTWH(leftPad, topPad, chartW, chartH));
    canvas.drawPath(areaPath, areaPaint);

    final linePaint = Paint()
      ..color = AppColors.primaryNavy
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke;
    canvas.drawPath(linePath, linePaint);

    final dotPaint = Paint()..color = AppColors.primaryNavy;
    for (var i = 0; i < values.length; i++) {
      final x = leftPad + chartW * i / (values.length - 1);
      final normalized = (values[i] / 1000.0).clamp(0.0, 1.0);
      final y = topPad + chartH * (1 - normalized);
      canvas.drawCircle(Offset(x, y), 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _WaterLevelChartPainter oldDelegate) =>
      oldDelegate.values != values;
}
