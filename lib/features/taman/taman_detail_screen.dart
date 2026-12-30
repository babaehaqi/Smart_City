import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'taman_map_screen.dart';
import 'taman_model.dart';

/// Implements Figma `35-taman detail` (node 615:1889), including the 24-hour
/// color-coded AQI bar chart and expandable `Waktu | Konsentrasi PM` table.
class TamanDetailScreen extends StatefulWidget {
  const TamanDetailScreen({
    super.key,
    required this.park,
    required this.onNavTap,
  });

  final TamanItem park;
  final ValueChanged<int> onNavTap;

  @override
  State<TamanDetailScreen> createState() => _TamanDetailScreenState();
}

class _TamanDetailScreenState extends State<TamanDetailScreen> {
  bool _showPmTable = false;

  void _openMapScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TamanMapScreen(
          park: widget.park,
          onNavTap: widget.onNavTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final park = widget.park;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: park.name,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Park hero photo (node 618:1866)
                  Container(
                    height: 203,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x2B000000),
                          offset: Offset(0, 4),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      park.imageAsset,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Date label (node 635:1881)
                  Text(
                    park.dateLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 3-metric bar: Kelembaban, Udara, Suhu (node 635:1869)
                  _buildMetricsCard(park),
                  const SizedBox(height: 18),

                  // Lokasi card + Lihat Peta button + Distance (node 1069:2319)
                  _buildLocationCard(park),
                  const SizedBox(height: 22),

                  // Kualitas udara 24-hour bar chart card (node 634:1962)
                  _buildAirQualityCard(park),
                  const SizedBox(height: 18),

                  // Expandable Waktu | Konsentrasi PM table
                  AnimatedCrossFade(
                    duration: const Duration(milliseconds: 220),
                    crossFadeState: _showPmTable
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    firstChild: const SizedBox.shrink(),
                    secondChild: Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: _buildPmTable(park.pmReadings),
                    ),
                  ),

                  // Selengkapnya / Kecilkan toggle (node 780:2051)
                  Center(
                    child: InkWell(
                      key: const Key('taman_pm_toggle'),
                      onTap: () => setState(() => _showPmTable = !_showPmTable),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _showPmTable ? 'Kecilkan' : 'Selengkapnya',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primarySlate,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Icon(
                              _showPmTable
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              size: 24,
                              color: AppColors.primarySlate,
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
      bottomNavigationBar: JirBottomNav(
        currentIndex: 0,
        onTap: widget.onNavTap,
      ),
    );
  }

  Widget _buildMetricsCard(TamanItem park) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E9F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _MetricItem(
              iconWidget: const Icon(
                Icons.water_drop_outlined,
                size: 26,
                color: AppColors.primaryNavy,
              ),
              label: 'Kelembaban',
              value: park.humidity,
            ),
          ),
          Container(width: 1, height: 34, color: const Color(0xFFE5E9F0)),
          Expanded(
            child: _MetricItem(
              iconWidget: Image.asset(
                AppAssets.tamanIcWind,
                width: 28,
                height: 26,
                fit: BoxFit.contain,
              ),
              label: 'Udara',
              value: park.airPressure,
            ),
          ),
          Container(width: 1, height: 34, color: const Color(0xFFE5E9F0)),
          Expanded(
            child: _MetricItem(
              iconWidget: Image.asset(
                AppAssets.tamanIcTemp,
                width: 24,
                height: 30,
                fit: BoxFit.contain,
              ),
              label: 'Suhu',
              value: park.temperatureC,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationCard(TamanItem park) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E9F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Lokasi',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.textHeading,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.location_on_outlined,
                  size: 20,
                  color: AppColors.primaryNavy,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  park.address,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textPrimary,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                key: const Key('taman_detail_lihat_peta'),
                onPressed: _openMapScreen,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryNavy,
                  foregroundColor: AppColors.textWhite,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  minimumSize: const Size(120, 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 2,
                ),
                icon: const Icon(Icons.map_outlined, size: 15),
                label: const Text(
                  'Lihat Peta',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                park.distanceText,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAirQualityCard(TamanItem park) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            offset: Offset(0, 3),
            blurRadius: 8,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Navy Header (node 634:1984)
          Container(
            height: 38,
            color: AppColors.primaryNavy,
            alignment: Alignment.center,
            child: const Text(
              'Kualitas udara',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.textWhite,
              ),
            ),
          ),

          // 24-hour color-coded bar chart
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 14, 10),
            child: SizedBox(
              height: 220,
              child: CustomPaint(
                painter: _AirQualityBarChartPainter(values: park.hourlyAqi),
              ),
            ),
          ),

          // Legend row (node 634:2056)
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 0, 12, 14),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 6,
              children: [
                _AqiLegendDot(color: Color(0xFF4F983E), label: 'Baik'),
                _AqiLegendDot(color: Color(0xFFF9D94A), label: 'Sedang'),
                _AqiLegendDot(color: Color(0xFFF4A73D), label: 'Tidak Sehat'),
                _AqiLegendDot(
                  color: Color(0xFFD9453A),
                  label: 'Sangat Tidak Sehat',
                ),
                _AqiLegendDot(color: Color(0xFF7E3AF2), label: 'Berbahaya'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPmTable(List<TamanPmReading> rows) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(10),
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
        children: [
          Container(
            height: 46,
            color: AppColors.primaryNavy,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const Row(
              children: [
                Expanded(
                  child: Center(
                    child: Text(
                      'Waktu',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Konsentrasi PM',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...rows.asMap().entries.map((entry) {
            final idx = entry.key;
            final item = entry.value;
            final rowColor =
                idx.isEven ? const Color(0xFFF1F2F4) : AppColors.textWhite;
            return Container(
              height: 40,
              color: rowColor,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        item.time,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primarySlate,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        item.concentration,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primarySlate,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _MetricItem extends StatelessWidget {
  const _MetricItem({
    required this.iconWidget,
    required this.label,
    required this.value,
  });

  final Widget iconWidget;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        iconWidget,
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primarySlate,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AqiLegendDot extends StatelessWidget {
  const _AqiLegendDot({
    required this.color,
    required this.label,
  });

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w500,
            color: AppColors.textHeading,
          ),
        ),
      ],
    );
  }
}

class _AirQualityBarChartPainter extends CustomPainter {
  const _AirQualityBarChartPainter({required this.values});

  final List<double> values;

  static Color _barColor(double aqi) {
    if (aqi <= 50) return const Color(0xFF4F983E); // Baik
    if (aqi <= 100) return const Color(0xFFF9D94A); // Sedang
    if (aqi <= 150) return const Color(0xFFF4A73D); // Tidak Sehat
    if (aqi <= 200) return const Color(0xFFD9453A); // Sangat Tidak Sehat
    return const Color(0xFF7E3AF2); // Berbahaya
  }

  @override
  void paint(Canvas canvas, Size size) {
    const double leftPad = 30;
    const double rightPad = 4;
    const double topPad = 8;
    const double bottomPad = 24;

    final chartWidth = size.width - leftPad - rightPad;
    final chartHeight = size.height - topPad - bottomPad;
    const maxVal = 300.0;

    final gridPaint = Paint()
      ..color = const Color(0xFFD9DDE3)
      ..strokeWidth = 0.8;

    final axisPaint = Paint()
      ..color = const Color(0xFF9BA4B5)
      ..strokeWidth = 1.0;

    // Horizontal grid lines + Y-axis labels (0..300 step 50)
    for (int v = 0; v <= 300; v += 50) {
      final y = topPad + chartHeight * (1 - v / maxVal);
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(size.width - rightPad, y),
        v == 0 ? axisPaint : gridPaint,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: '$v',
          style: const TextStyle(
            fontSize: 8.5,
            color: AppColors.primarySlate,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPad - tp.width - 6, y - tp.height / 2));
    }

    // Vertical Y-axis line
    canvas.drawLine(
      Offset(leftPad, topPad),
      Offset(leftPad, topPad + chartHeight),
      axisPaint,
    );

    if (values.isEmpty) return;

    final slotWidth = chartWidth / values.length;
    final barWidth = (slotWidth * 0.72).clamp(4.0, 12.0);

    for (int i = 0; i < values.length; i++) {
      final clamped = values[i].clamp(0.0, maxVal);
      final barHeight = (clamped / maxVal) * chartHeight;
      final cx = leftPad + slotWidth * (i + 0.5);
      final rect = RRect.fromRectAndCorners(
        Rect.fromLTWH(
          cx - barWidth / 2,
          topPad + chartHeight - barHeight,
          barWidth,
          barHeight,
        ),
        topLeft: const Radius.circular(2),
        topRight: const Radius.circular(2),
      );
      canvas.drawRRect(rect, Paint()..color = _barColor(clamped));

      // X-axis hour labels 1..24
      final label = '${i + 1}';
      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: const TextStyle(
            fontSize: 7.5,
            color: AppColors.primarySlate,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(cx - tp.width / 2, topPad + chartHeight + 6));
    }
  }

  @override
  bool shouldRepaint(covariant _AirQualityBarChartPainter oldDelegate) {
    return oldDelegate.values != values;
  }
}
