import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';

/// Implements Figma Splash Layer 1 (node 656:1907) and Layer 2 (node 656:1911)
/// with the exact Figma prototype Smart Animate transition:
/// - After 1800ms delay on Layer 1
/// - 1667ms slow ease transition expanding Vector 2 across the viewport
/// - Tap anywhere on Layer 2 to navigate to Home (3-home before login)
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onComplete,
  });

  final VoidCallback onComplete;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const double _designWidth = 402.0;
  static const double _designHeight = 874.0;

  late final AnimationController _controller;
  late final Animation<double> _smartAnimate;
  late final Animation<double> _layer2Opacity;
  Timer? _delayTimer;
  bool _hasCompleted = false;

  @override
  void initState() {
    super.initState();
    // Figma Smart Animate duration: 1.6668s, easing: SLOW
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1667),
    );
    _smartAnimate = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    );
    _layer2Opacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 1.0, curve: Curves.easeOut),
    );

    // Figma AFTER_DELAY: 1.8s
    _delayTimer = Timer(const Duration(milliseconds: 1800), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (_controller.value >= 0.85 && !_hasCompleted) {
      _hasCompleted = true;
      widget.onComplete();
    } else if (_controller.status == AnimationStatus.dismissed) {
      // Allow impatient users to trigger Layer 2 immediately on tap
      _delayTimer?.cancel();
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _handleTap,
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final screenW = constraints.maxWidth;
            final screenH = constraints.maxHeight;
            final sx = screenW / _designWidth;
            final sy = screenH / _designHeight;
            // Preserve proportions cleanly on taller/wider phones
            final scale = sx < sy ? sx : sy;

            return AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = _smartAnimate.value;
                final fade2 = _layer2Opacity.value;

                // Background interpolates #FCFCFC -> #EAEFF3
                final bgColor = Color.lerp(
                  AppColors.splashLightBg,
                  AppColors.splashSecondaryBg,
                  t,
                )!;

                // Vector 2 Smart Animate geometry:
                // Frame 1: left=122, top=796, w=481.889, h=238.425
                // Frame 2: left=-1274, top=-422, w=1878, h=1456
                final vecLeft = lerpDouble(122.0 * sx, -1274.0 * sx, t)!;
                final vecTop = lerpDouble(796.0 * sy, -422.0 * sy, t)!;
                final vecWidth = lerpDouble(481.889 * sx, 1878.0 * sx, t)!;
                final vecHeight = lerpDouble(238.425 * sy, 1456.0 * sy, t)!;

                return Container(
                  decoration: BoxDecoration(color: bgColor),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Layer 1 center JIR logo (node 656:1908 / 656:1916)
                      Positioned(
                        left: 60 * sx,
                        top: 333 * sy,
                        width: 281 * sx,
                        height: 207 * sy,
                        child: Center(
                          child: Container(
                            width: 281 * scale,
                            height: 207 * scale,
                            decoration: const BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x22000000),
                                  offset: Offset(0, 4),
                                  blurRadius: 12,
                                  spreadRadius: -14,
                                ),
                              ],
                            ),
                            child: Image.asset(
                              AppAssets.splashLogoJir,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),

                      // Smart-Animated expanding blue gradient wave (Vector 2)
                      Positioned(
                        left: vecLeft,
                        top: vecTop,
                        width: vecWidth,
                        height: vecHeight,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Start fill (#355469) fading out as gradient takes over
                            Opacity(
                              opacity: (1.0 - t).clamp(0.0, 1.0),
                              child: SvgPicture.asset(
                                AppAssets.splashVector1,
                                fit: BoxFit.fill,
                              ),
                            ),
                            // Target blue linear gradient (#A0CFEE -> #004E92)
                            Opacity(
                              opacity: t.clamp(0.0, 1.0),
                              child: SvgPicture.asset(
                                AppAssets.splashVector2,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Layer 2 content: 4 icons + tagline + bottom JIR label
                      if (fade2 > 0.0)
                        Opacity(
                          opacity: fade2,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              // Tagline: PANTAU BANJIR DAN KERUMUNAN (node 656:1906)
                              Positioned(
                                left: 98 * sx,
                                top: 374 * sy,
                                width: 205 * sx,
                                child: Text(
                                  'PANTAU\nBANJIR DAN\nKERUMUNAN',
                                  textAlign: TextAlign.right,
                                  style: GoogleFonts.koHo(
                                    fontSize: 32 * scale,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textWhite,
                                    height: 1.3,
                                  ),
                                ),
                              ),

                              // 4 circular JIR icons (node 658:1861)
                              Positioned(
                                left: -52 * sx,
                                top: 189 * sy,
                                width: 454 * sx,
                                height: 462 * sy,
                                child: IgnorePointer(
                                  child: Image.asset(
                                    AppAssets.splashIconsJir,
                                    fit: BoxFit.contain,
                                    alignment: Alignment.centerLeft,
                                  ),
                                ),
                              ),

                              // Bottom JIR label (node 978:2192)
                              Positioned(
                                left: 0,
                                right: 0,
                                top: 770 * sy,
                                child: Center(
                                  child: Text(
                                    'JIR',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.koHo(
                                      fontSize: 32 * scale,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textWhite,
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
