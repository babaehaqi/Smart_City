import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'taman_model.dart';
import 'taman_navigation_screen.dart';

/// Implements Figma `38-directions` (node 983:2425) and the `Banjir`
/// flood-avoidance route variant (node 1724:6347).
class TamanDirectionsScreen extends StatefulWidget {
  const TamanDirectionsScreen({
    super.key,
    required this.park,
    required this.onNavTap,
    this.initialAvoidFlood = false,
  });

  final TamanItem park;
  final ValueChanged<int> onNavTap;
  final bool initialAvoidFlood;

  @override
  State<TamanDirectionsScreen> createState() => _TamanDirectionsScreenState();
}

class _TamanDirectionsScreenState extends State<TamanDirectionsScreen> {
  int _selectedTransportIndex = 0;
  late bool _avoidFlood;

  @override
  void initState() {
    super.initState();
    _avoidFlood = widget.initialAvoidFlood;
  }

  TamanTransportOption get _selectedTransport =>
      TamanCatalog.transportOptions[_selectedTransportIndex];

  List<TamanRouteStep> get _routeSteps => _avoidFlood
      ? TamanCatalog.floodAvoidanceRouteSteps
      : TamanCatalog.normalRouteSteps;

  void _startNavigation() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TamanNavigationScreen(
          park: widget.park,
          transport: _selectedTransport,
          avoidFlood: _avoidFlood,
          onNavTap: widget.onNavTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final transport = _selectedTransport;
    final steps = _routeSteps;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: widget.park.name,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: Stack(
              children: [
                // Top interactive map preview with painted route overlay
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 270,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        AppAssets.petaJakarta,
                        fit: BoxFit.cover,
                      ),
                      CustomPaint(
                        painter: _RoutePreviewPainter(avoidFlood: _avoidFlood),
                      ),
                      if (_avoidFlood)
                        Positioned(
                          top: 14,
                          right: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.warningYellow,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppColors.shadowColor,
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.water_rounded,
                                  size: 14,
                                  color: AppColors.textBlack,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'Rute Hindari Banjir',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textBlack,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // Scrollable white route sheet (node 1019:2393)
                Positioned.fill(
                  top: 215,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.textWhite,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(26),
                        topRight: Radius.circular(26),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x33000000),
                          offset: Offset(0, -3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Drag handle (node 1019:2389)
                          Center(
                            child: Container(
                              width: 90,
                              height: 6,
                              decoration: BoxDecoration(
                                color: const Color(0xFFD0D5DD),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Header: Jalan Kaki + 780 m
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                transport.label,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textHeading,
                                ),
                              ),
                              Text(
                                widget.park.distanceText,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textHeading,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),

                          // 4 Transport mode chips (nodes 1019:2397..2417)
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: TamanCatalog.transportOptions
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                final idx = entry.key;
                                final option = entry.value;
                                final selected = idx == _selectedTransportIndex;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: InkWell(
                                    onTap: () => setState(
                                      () => _selectedTransportIndex = idx,
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? AppColors.primaryNavy
                                            : const Color(0xFFF2F4F7),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            option.icon,
                                            size: 16,
                                            color: selected
                                                ? AppColors.textWhite
                                                : AppColors.primarySlate,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            option.durationText,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: selected
                                                  ? AppColors.textWhite
                                                  : AppColors.primarySlate,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Prompt + duration (nodes 1023:2461 & 1023:2470)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  'Pilih ${transport.promptLabel} sebagai transportasi?',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textHeading,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                transport.durationText,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primaryNavy,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Ya, Mulai button + Hindari Banjir toggle chip
                          Wrap(
                            spacing: 10,
                            runSpacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              ElevatedButton(
                                key: const Key('taman_directions_start'),
                                onPressed: _startNavigation,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryNavy,
                                  foregroundColor: AppColors.textWhite,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 8,
                                  ),
                                  minimumSize: const Size(94, 32),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 1,
                                ),
                                child: const Text(
                                  'Ya, Mulai',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              InkWell(
                                key: const Key('taman_avoid_flood_toggle'),
                                onTap: () => setState(
                                  () => _avoidFlood = !_avoidFlood,
                                ),
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _avoidFlood
                                        ? AppColors.warningYellow
                                        : const Color(0xFFF2F4F7),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: _avoidFlood
                                          ? const Color(0xFFD9A300)
                                          : const Color(0xFFD5DCE5),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.water_drop_rounded,
                                        size: 14,
                                        color: _avoidFlood
                                            ? AppColors.textBlack
                                            : AppColors.primarySlate,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        'Hindari Banjir',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          color: _avoidFlood
                                              ? AppColors.textBlack
                                              : AppColors.primarySlate,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          const Divider(height: 1, color: AppColors.divider),
                          const SizedBox(height: 16),

                          // Section: Rute yang dilalui (nodes 1023:2472, 2424, 2475)
                          const Text(
                            'Rute yang dilalui',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textHeading,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Rute tercepat lewat perumahan taman apel',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: AppColors.primarySlate,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFE7D9),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'Padat',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.accentOrange,
                                  ),
                                ),
                              ),
                              if (_avoidFlood) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE7F4E4),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Text(
                                    'Bebas Banjir',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF2E6B24),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Origin point (node 1023:2425)
                          _EndpointRow(
                            title: 'Perumahan Griya Setiabudi',
                            subtitle:
                                'Kec apa aja boleh jalan keburu sampe bismillah',
                            badgeLabel: 'Mulai',
                            isStart: true,
                          ),
                          const SizedBox(height: 10),

                          // Turn-by-turn steps
                          ...steps.map(
                            (step) => _RouteStepRow(step: step),
                          ),
                          const SizedBox(height: 6),

                          // Destination point (node 1023:2449)
                          _EndpointRow(
                            title: widget.park.name,
                            subtitle:
                                'Kec apa aja boleh jalan keburu sampe bismillah',
                            badgeLabel: 'Sampai',
                            isStart: false,
                          ),
                        ],
                      ),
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
        onTap: widget.onNavTap,
      ),
    );
  }
}

class _EndpointRow extends StatelessWidget {
  const _EndpointRow({
    required this.title,
    required this.subtitle,
    required this.badgeLabel,
    required this.isStart,
  });

  final String title;
  final String subtitle;
  final String badgeLabel;
  final bool isStart;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 10.5,
                  color: AppColors.primarySlate,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: isStart
                ? const Color(0xFFEAF0F7)
                : const Color(0xFFE7F4E4),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            badgeLabel,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isStart
                  ? AppColors.primaryNavy
                  : const Color(0xFF2E6B24),
            ),
          ),
        ),
      ],
    );
  }
}

class _RouteStepRow extends StatelessWidget {
  const _RouteStepRow({required this.step});

  final TamanRouteStep step;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: step.isFloodWarning
                      ? AppColors.warningYellow
                      : const Color(0xFFEDF2F7),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  step.icon,
                  size: 16,
                  color: step.isFloodWarning
                      ? AppColors.textBlack
                      : AppColors.primaryNavy,
                ),
              ),
              Container(
                width: 2,
                height: 24,
                color: const Color(0xFFDCE2EB),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.distance,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    step.instruction,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textPrimary,
                      height: 1.35,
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
}

class _RoutePreviewPainter extends CustomPainter {
  const _RoutePreviewPainter({required this.avoidFlood});

  final bool avoidFlood;

  @override
  void paint(Canvas canvas, Size size) {
    final start = Offset(size.width * 0.25, size.height * 0.68);
    final end = Offset(size.width * 0.72, size.height * 0.30);

    final path = Path()..moveTo(start.dx, start.dy);
    if (avoidFlood) {
      path
        ..lineTo(size.width * 0.32, size.height * 0.32)
        ..lineTo(size.width * 0.54, size.height * 0.26)
        ..lineTo(end.dx, end.dy);
    } else {
      path
        ..lineTo(size.width * 0.48, size.height * 0.62)
        ..lineTo(size.width * 0.56, size.height * 0.42)
        ..lineTo(end.dx, end.dy);
    }

    final borderPaint = Paint()
      ..color = AppColors.textWhite
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final routePaint = Paint()
      ..color = avoidFlood ? const Color(0xFF2E7D32) : AppColors.linkBlue
      ..strokeWidth = 4.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, borderPaint);
    canvas.drawPath(path, routePaint);

    // Start blue dot & end red pin dot
    canvas.drawCircle(start, 7, Paint()..color = AppColors.textWhite);
    canvas.drawCircle(start, 4.5, Paint()..color = AppColors.linkBlue);

    canvas.drawCircle(end, 8, Paint()..color = AppColors.textWhite);
    canvas.drawCircle(end, 5.5, Paint()..color = AppColors.dangerRed);
  }

  @override
  bool shouldRepaint(covariant _RoutePreviewPainter oldDelegate) {
    return oldDelegate.avoidFlood != avoidFlood;
  }
}
