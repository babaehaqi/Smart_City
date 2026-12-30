import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';

class TamanPmReading {
  const TamanPmReading({
    required this.time,
    required this.concentration,
  });

  final String time;
  final String concentration;
}

class TamanRouteStep {
  const TamanRouteStep({
    required this.distance,
    required this.instruction,
    required this.icon,
    this.isFloodWarning = false,
  });

  final String distance;
  final String instruction;
  final IconData icon;
  final bool isFloodWarning;
}

class TamanTransportOption {
  const TamanTransportOption({
    required this.id,
    required this.label,
    required this.promptLabel,
    required this.durationText,
    required this.etaTime,
    required this.icon,
  });

  final String id;
  final String label;
  final String promptLabel;
  final String durationText;
  final String etaTime;
  final IconData icon;
}

class TamanItem {
  const TamanItem({
    required this.id,
    required this.name,
    required this.shortDistanceLabel,
    required this.distanceText,
    required this.walkDurationText,
    required this.imageAsset,
    required this.address,
    required this.cityLabel,
    required this.dateLabel,
    required this.humidity,
    required this.airPressure,
    required this.temperatureC,
    required this.openingHours,
    required this.hourlyAqi,
    required this.pmReadings,
    required this.pinAlignment,
    this.isNearest = true,
  });

  final String id;
  final String name;
  final String shortDistanceLabel;
  final String distanceText;
  final String walkDurationText;
  final String imageAsset;
  final String address;
  final String cityLabel;
  final String dateLabel;
  final String humidity;
  final String airPressure;
  final String temperatureC;
  final String openingHours;
  final List<double> hourlyAqi;
  final List<TamanPmReading> pmReadings;
  final Alignment pinAlignment;
  final bool isNearest;

  String get mapChipLabel => '$name, Jakarta';
}

/// Static catalog & route data matching Figma `34-fitur taman` through `39-start`
/// and the `Banjir` flood-avoidance route screen.
class TamanCatalog {
  TamanCatalog._();

  static const List<TamanPmReading> defaultPmReadings = [
    TamanPmReading(time: '20:00', concentration: '39.1'),
    TamanPmReading(time: '19:00', concentration: '39.1'),
    TamanPmReading(time: '18:00', concentration: '39.1'),
    TamanPmReading(time: '17:00', concentration: '39.1'),
    TamanPmReading(time: '16:00', concentration: '39.1'),
    TamanPmReading(time: '15:00', concentration: '39.1'),
    TamanPmReading(time: '14:00', concentration: '39.1'),
  ];

  // Exact 24-hour bar heights mirrored from Figma 35-taman detail (node 615:1889)
  static const List<double> cattleyaHourlyAqi = [
    12, 46, 32, 148, 98, 178, 245, 292, 28, 36, 165, 12,
    12, 12, 22, 28, 36, 122, 96, 44, 96, 224, 12, 96,
  ];

  static const List<double> srengsengHourlyAqi = [
    18, 34, 42, 112, 84, 142, 188, 210, 44, 38, 118, 24,
    16, 20, 32, 48, 62, 110, 88, 52, 74, 156, 26, 68,
  ];

  static const List<double> ayodyaHourlyAqi = [
    22, 48, 54, 134, 102, 160, 218, 242, 56, 46, 138, 30,
    24, 28, 40, 52, 68, 130, 104, 60, 86, 172, 34, 82,
  ];

  static const List<TamanItem> parks = [
    TamanItem(
      id: 'cattleya',
      name: 'Taman Cattleya',
      shortDistanceLabel: '780 M',
      distanceText: '780 m',
      walkDurationText: '13 menit',
      imageAsset: AppAssets.tamanCattleya,
      address:
          'Jl. Letjen S. Parman, RT.15/RW.1, Kemanggisan, Kec. Palmerah, Kota Jakarta Barat, Daerah Khusus Ibukota Jakarta 11480',
      cityLabel: 'Jakarta Barat',
      dateLabel: '03 Januari 2025',
      humidity: '90%',
      airPressure: '1.016,00',
      temperatureC: '27°C',
      openingHours: 'Buka 24 jam',
      hourlyAqi: cattleyaHourlyAqi,
      pmReadings: defaultPmReadings,
      pinAlignment: Alignment(-0.22, -0.05),
      isNearest: true,
    ),
    TamanItem(
      id: 'srengseng',
      name: 'Taman Srengseng',
      shortDistanceLabel: '7 KM',
      distanceText: '7 km',
      walkDurationText: '42 menit',
      imageAsset: AppAssets.tamanSrengseng,
      address:
          'Jl. H. Kelik, RT.8/RW.6, Srengseng, Kec. Kembangan, Kota Jakarta Barat, Daerah Khusus Ibukota Jakarta 11630',
      cityLabel: 'Jakarta Barat',
      dateLabel: '03 Januari 2025',
      humidity: '84%',
      airPressure: '1.014,20',
      temperatureC: '28°C',
      openingHours: 'Buka 07:00 - 17:00',
      hourlyAqi: srengsengHourlyAqi,
      pmReadings: defaultPmReadings,
      pinAlignment: Alignment(-0.42, 0.14),
      isNearest: true,
    ),
    TamanItem(
      id: 'ayodya',
      name: 'Taman Ayodya - Barito',
      shortDistanceLabel: '9 KM',
      distanceText: '9 km',
      walkDurationText: '55 menit',
      imageAsset: AppAssets.tamanAyodya,
      address:
          'Jl. Lamandau III No.RT.4, RT.4/RW.7, Kramat Pela, Kec. Kby. Baru, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12130',
      cityLabel: 'Jakarta Selatan',
      dateLabel: '03 Januari 2025',
      humidity: '82%',
      airPressure: '1.015,10',
      temperatureC: '29°C',
      openingHours: 'Buka 24 jam',
      hourlyAqi: ayodyaHourlyAqi,
      pmReadings: defaultPmReadings,
      pinAlignment: Alignment(-0.18, 0.34),
      isNearest: true,
    ),
    TamanItem(
      id: 'tebet',
      name: 'Taman Tebet Eco Park',
      shortDistanceLabel: '11 KM',
      distanceText: '11 km',
      walkDurationText: '65 menit',
      imageAsset: AppAssets.tamanTebet,
      address:
          'Jl. Tebet Barat Raya, RT.1/RW.10, Tebet Bar., Kec. Tebet, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12820',
      cityLabel: 'Jakarta Selatan',
      dateLabel: '03 Januari 2025',
      humidity: '86%',
      airPressure: '1.015,80',
      temperatureC: '28°C',
      openingHours: 'Buka 06:00 - 18:00',
      hourlyAqi: srengsengHourlyAqi,
      pmReadings: defaultPmReadings,
      pinAlignment: Alignment(0.16, 0.30),
      isNearest: false,
    ),
    TamanItem(
      id: 'menteng',
      name: 'Taman Menteng',
      shortDistanceLabel: '8.5 KM',
      distanceText: '8.5 km',
      walkDurationText: '50 menit',
      imageAsset: AppAssets.tamanMenteng,
      address:
          'Jl. HOS. Cokroaminoto, RT.3/RW.5, Menteng, Kec. Menteng, Kota Jakarta Pusat, Daerah Khusus Ibukota Jakarta 10310',
      cityLabel: 'Jakarta Pusat',
      dateLabel: '03 Januari 2025',
      humidity: '85%',
      airPressure: '1.016,00',
      temperatureC: '28°C',
      openingHours: 'Buka 24 jam',
      hourlyAqi: ayodyaHourlyAqi,
      pmReadings: defaultPmReadings,
      pinAlignment: Alignment(0.06, -0.02),
      isNearest: false,
    ),
  ];

  static const List<TamanTransportOption> transportOptions = [
    TamanTransportOption(
      id: 'walk',
      label: 'Jalan Kaki',
      promptLabel: 'jalan kaki',
      durationText: '13 menit',
      etaTime: '12:05',
      icon: Icons.directions_walk_rounded,
    ),
    TamanTransportOption(
      id: 'car',
      label: 'Mobil',
      promptLabel: 'mobil',
      durationText: '5 menit',
      etaTime: '11:57',
      icon: Icons.directions_car_outlined,
    ),
    TamanTransportOption(
      id: 'moto',
      label: 'Motor',
      promptLabel: 'motor',
      durationText: '4 menit',
      etaTime: '11:56',
      icon: Icons.two_wheeler_rounded,
    ),
    TamanTransportOption(
      id: 'transit',
      label: 'Transportasi Umum',
      promptLabel: 'transportasi umum',
      durationText: '18 menit',
      etaTime: '12:10',
      icon: Icons.directions_bus_outlined,
    ),
  ];

  static const List<TamanRouteStep> normalRouteSteps = [
    TamanRouteStep(
      distance: '130 m',
      instruction: 'Belok kanan ke arah jalan Jalan Manggis',
      icon: Icons.turn_right_rounded,
    ),
    TamanRouteStep(
      distance: '230 m',
      instruction: 'Belok kiri ke arah jalan dimana aja komplek apel',
      icon: Icons.turn_left_rounded,
    ),
    TamanRouteStep(
      distance: '420 m',
      instruction: 'Tetap lurus di jalan komplek apel',
      icon: Icons.straight_rounded,
    ),
  ];

  static const List<TamanRouteStep> floodAvoidanceRouteSteps = [
    TamanRouteStep(
      distance: '130 m',
      instruction:
          'Belok kanan ke arah jalan Jalan Jeruk untuk menghindari banjir',
      icon: Icons.turn_right_rounded,
      isFloodWarning: true,
    ),
    TamanRouteStep(
      distance: '230 m',
      instruction: 'Belok kiri ke arah jalan sawo',
      icon: Icons.turn_left_rounded,
    ),
    TamanRouteStep(
      distance: '420 m',
      instruction: 'Tetap lurus di jalan komplek sawo',
      icon: Icons.straight_rounded,
    ),
  ];
}
