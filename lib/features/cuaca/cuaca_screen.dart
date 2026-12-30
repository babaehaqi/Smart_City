import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_bottom_nav.dart';

class _HourlyForecastItem {
  const _HourlyForecastItem({
    required this.time,
    required this.tempC,
    required this.condition,
    required this.iconAsset,
  });

  final String time;
  final int tempC;
  final String condition;
  final String iconAsset;
}

class _DailyForecastItem {
  const _DailyForecastItem({
    required this.month,
    required this.day,
    required this.year,
    required this.sectionTitle,
    required this.heroTempC,
    required this.minTempC,
    required this.maxTempC,
    required this.condition,
    required this.heroIconAsset,
    required this.tempDelta,
  });

  final String month;
  final String day;
  final String year;
  final String sectionTitle;
  final int heroTempC;
  final int minTempC;
  final int maxTempC;
  final String condition;
  final String heroIconAsset;
  final int tempDelta;
}

/// Implements Figma `40-cuaca` (before login, node 880:1963),
/// `40-cuaca` (after login with user greeting, node 954:2114),
/// `Component 12` (7-day date pills), and `Component 13` (hourly forecast pills).
class CuacaScreen extends StatefulWidget {
  const CuacaScreen({
    super.key,
    required this.authState,
    required this.onNavTap,
  });

  final AppAuthState authState;
  final ValueChanged<int> onNavTap;

  @override
  State<CuacaScreen> createState() => _CuacaScreenState();
}

class _CuacaScreenState extends State<CuacaScreen> {
  static const Color _heroYellow = Color(0xFFFEE67A);
  static const Color _heroText = Color(0xFF6C6969);

  static const List<_HourlyForecastItem> _baseHourly = [
    _HourlyForecastItem(
      time: '01:00',
      tempC: 23,
      condition: 'Berawan',
      iconAsset: AppAssets.cuacaNightCloudy,
    ),
    _HourlyForecastItem(
      time: '02:00',
      tempC: 23,
      condition: 'Berawan',
      iconAsset: AppAssets.cuacaNightCloudy,
    ),
    _HourlyForecastItem(
      time: '03:00',
      tempC: 23,
      condition: 'Berawan',
      iconAsset: AppAssets.cuacaNightCloudy,
    ),
    _HourlyForecastItem(
      time: '04:00',
      tempC: 23,
      condition: 'Berawan',
      iconAsset: AppAssets.cuacaNightCloudy,
    ),
    _HourlyForecastItem(
      time: '05:00',
      tempC: 25,
      condition: 'Cerah Berawan',
      iconAsset: AppAssets.cuacaPartlyCloudy,
    ),
    _HourlyForecastItem(
      time: '06:00',
      tempC: 25,
      condition: 'Cerah Berawan',
      iconAsset: AppAssets.cuacaPartlyCloudy,
    ),
    _HourlyForecastItem(
      time: '07:00',
      tempC: 26,
      condition: 'Cerah Berawan',
      iconAsset: AppAssets.cuacaPartlyCloudy,
    ),
    _HourlyForecastItem(
      time: '08:00',
      tempC: 26,
      condition: 'Cerah Berawan',
      iconAsset: AppAssets.cuacaPartlyCloudy,
    ),
    _HourlyForecastItem(
      time: '09:00',
      tempC: 27,
      condition: 'Cerah',
      iconAsset: AppAssets.cuacaSun,
    ),
    _HourlyForecastItem(
      time: '10:00',
      tempC: 27,
      condition: 'Cerah',
      iconAsset: AppAssets.cuacaSun,
    ),
    _HourlyForecastItem(
      time: '11:00',
      tempC: 27,
      condition: 'Cerah',
      iconAsset: AppAssets.cuacaSun,
    ),
    _HourlyForecastItem(
      time: '12:00',
      tempC: 28,
      condition: 'Cerah',
      iconAsset: AppAssets.cuacaSun,
    ),
  ];

  static const List<_DailyForecastItem> _days = [
    _DailyForecastItem(
      month: 'Jan',
      day: '27',
      year: '2025',
      sectionTitle: '27 Jan 2025',
      heroTempC: 26,
      minTempC: 23,
      maxTempC: 28,
      condition: 'Cerah Berawan',
      heroIconAsset: AppAssets.cuacaPartlyCloudy,
      tempDelta: -1,
    ),
    _DailyForecastItem(
      month: 'Jan',
      day: '28',
      year: '2025',
      sectionTitle: '28 Jan 2025',
      heroTempC: 25,
      minTempC: 22,
      maxTempC: 27,
      condition: 'Berawan',
      heroIconAsset: AppAssets.cuacaPartlyCloudy,
      tempDelta: -2,
    ),
    _DailyForecastItem(
      month: 'Jan',
      day: '29',
      year: '2025',
      sectionTitle: 'Kemarin',
      heroTempC: 28,
      minTempC: 24,
      maxTempC: 29,
      condition: 'Cerah',
      heroIconAsset: AppAssets.cuacaSun,
      tempDelta: 1,
    ),
    _DailyForecastItem(
      month: 'Jan',
      day: '30',
      year: '2025',
      sectionTitle: 'Hari ini',
      heroTempC: 27,
      minTempC: 27,
      maxTempC: 27,
      condition: 'Cerah',
      heroIconAsset: AppAssets.cuacaSun,
      tempDelta: 0,
    ),
    _DailyForecastItem(
      month: 'Jan',
      day: '31',
      year: '2025',
      sectionTitle: 'Besok',
      heroTempC: 28,
      minTempC: 24,
      maxTempC: 30,
      condition: 'Cerah Berawan',
      heroIconAsset: AppAssets.cuacaPartlyCloudy,
      tempDelta: 1,
    ),
    _DailyForecastItem(
      month: 'Feb',
      day: '01',
      year: '2025',
      sectionTitle: '01 Feb 2025',
      heroTempC: 26,
      minTempC: 23,
      maxTempC: 28,
      condition: 'Cerah Berawan',
      heroIconAsset: AppAssets.cuacaPartlyCloudy,
      tempDelta: -1,
    ),
    _DailyForecastItem(
      month: 'Feb',
      day: '02',
      year: '2025',
      sectionTitle: '02 Feb 2025',
      heroTempC: 29,
      minTempC: 25,
      maxTempC: 31,
      condition: 'Cerah',
      heroIconAsset: AppAssets.cuacaSun,
      tempDelta: 2,
    ),
  ];

  int _selectedDayIndex = 3; // Default: Jan 30 2025 ("Hari ini")
  int? _selectedHourIndex; // Null means show the day's default hero weather

  @override
  Widget build(BuildContext context) {
    final day = _days[_selectedDayIndex];
    final activeHour =
        _selectedHourIndex != null ? _baseHourly[_selectedHourIndex!] : null;

    final displayTemp = activeHour != null
        ? activeHour.tempC + day.tempDelta
        : day.heroTempC;
    final displayCondition =
        activeHour != null ? activeHour.condition : day.condition;
    final displayIcon =
        activeHour != null ? activeHour.iconAsset : day.heroIconAsset;

    final topInset = MediaQuery.paddingOf(context).top;

    return ListenableBuilder(
      listenable: widget.authState,
      builder: (context, _) {
        final isLoggedIn = widget.authState.isLoggedIn;
        final greetingName = widget.authState.username;

        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: Column(
            children: [
              // Navy status bar band (node 880:1986)
              Container(
                width: double.infinity,
                height: topInset > 0 ? topInset : 18,
                color: AppColors.primaryNavy,
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Slanted yellow hero weather card
                      _buildSlantedHero(
                        context: context,
                        isLoggedIn: isLoggedIn,
                        greetingName: greetingName,
                        tempC: displayTemp,
                        minTempC: day.minTempC,
                        maxTempC: day.maxTempC,
                        condition: displayCondition,
                        iconAsset: displayIcon,
                      ),
                      const SizedBox(height: 18),

                      // Component 13: Hourly forecast pills
                      SizedBox(
                        height: 122,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          scrollDirection: Axis.horizontal,
                          itemCount: _baseHourly.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 10),
                          itemBuilder: (context, index) {
                            final item = _baseHourly[index];
                            final selected = _selectedHourIndex == index;
                            final adjustedTemp = item.tempC + day.tempDelta;
                            return _HourlyPill(
                              time: item.time,
                              tempText: '$adjustedTemp° C',
                              iconAsset: item.iconAsset,
                              selected: selected,
                              onTap: () => setState(() {
                                _selectedHourIndex =
                                    selected ? null : index;
                              }),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 22),

                      // Section title: "Hari ini" (node 880:2060)
                      Center(
                        child: Text(
                          day.sectionTitle,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primarySlate,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Component 12: 7-day forecast date pills
                      SizedBox(
                        height: 106,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          scrollDirection: Axis.horizontal,
                          itemCount: _days.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final d = _days[index];
                            final isSelected = index == _selectedDayIndex;
                            return _DatePill(
                              month: d.month,
                              day: d.day,
                              year: d.year,
                              selected: isSelected,
                              onTap: () => setState(() {
                                _selectedDayIndex = index;
                                _selectedHourIndex = null;
                              }),
                            );
                          },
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
      },
    );
  }

  Widget _buildSlantedHero({
    required BuildContext context,
    required bool isLoggedIn,
    required String greetingName,
    required int tempC,
    required int minTempC,
    required int maxTempC,
    required String condition,
    required String iconAsset,
  }) {
    return CustomPaint(
      painter: _SlantedHeroShadowPainter(),
      child: ClipPath(
        clipper: _SlantedHeroClipper(),
        child: Container(
          height: 365,
          width: double.infinity,
          color: _heroYellow,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // Large weather icon positioned on the left (node 880:2055)
              Positioned(
                left: -24,
                top: isLoggedIn ? 94 : 68,
                width: 245,
                height: 245,
                child: Image.asset(
                  iconAsset,
                  fit: BoxFit.contain,
                ),
              ),

              // Top bar: Back arrow + Meruya Selatan + optional greeting
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          key: const Key('cuaca_back_button'),
                          onTap: () => Navigator.of(context).maybePop(),
                          borderRadius: BorderRadius.circular(20),
                          child: const Padding(
                            padding: EdgeInsets.all(6),
                            child: Icon(
                              Icons.arrow_back,
                              size: 22,
                              color: _heroText,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Meruya Selatan',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: _heroText,
                          ),
                        ),
                      ],
                    ),
                    if (isLoggedIn) ...[
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          'Hello, $greetingName',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: _heroText,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Right weather readout: 27° C, Cerah, 27°/27° C
              Positioned(
                right: 24,
                top: 96,
                width: 158,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$tempC° C',
                      style: const TextStyle(
                        fontSize: 44,
                        fontWeight: FontWeight.w700,
                        color: _heroText,
                        height: 1.05,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      condition,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: _heroText,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$minTempC°/$maxTempC° C',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _heroText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HourlyPill extends StatelessWidget {
  const _HourlyPill({
    required this.time,
    required this.tempText,
    required this.iconAsset,
    required this.selected,
    required this.onTap,
  });

  final String time;
  final String tempText;
  final String iconAsset;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 60,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFEAF0F6) : AppColors.textWhite,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: AppColors.primarySlate,
            width: selected ? 2.0 : 1.0,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                time,
                maxLines: 1,
                softWrap: false,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primarySlate,
                ),
              ),
            ),
            Image.asset(
              iconAsset,
              width: 34,
              height: 34,
              fit: BoxFit.contain,
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                tempText,
                maxLines: 1,
                softWrap: false,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primarySlate,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DatePill extends StatelessWidget {
  const _DatePill({
    required this.month,
    required this.day,
    required this.year,
    required this.selected,
    required this.onTap,
  });

  final String month;
  final String day;
  final String year;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textColor = selected ? AppColors.textWhite : AppColors.primarySlate;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 54,
        decoration: BoxDecoration(
          color: selected ? AppColors.primarySlate : AppColors.textWhite,
          borderRadius: BorderRadius.circular(27),
          border: Border.all(
            color: AppColors.primarySlate,
            width: 1.0,
          ),
        ),
        child: Center(
          child: Text(
            '$month\n$day\n$year',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: textColor,
              height: 1.3,
            ),
          ),
        ),
      ),
    );
  }
}

Path _buildSlantedHeroPath(Size size) {
  final leftY = size.height - 6;
  final rightY = size.height - 86;
  const radius = 14.0;

  return Path()
    ..moveTo(0, 0)
    ..lineTo(size.width, 0)
    ..lineTo(size.width, rightY - radius)
    ..quadraticBezierTo(size.width, rightY, size.width - radius, rightY + 3)
    ..lineTo(radius, leftY - 2)
    ..quadraticBezierTo(0, leftY, 0, leftY - radius)
    ..close();
}

class _SlantedHeroClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => _buildSlantedHeroPath(size);

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _SlantedHeroShadowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = _buildSlantedHeroPath(size);
    canvas.drawShadow(path, const Color(0x55000000), 6.0, false);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
