import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';

/// Implements Figma `17-unggah feeds lapor` loading state (node 1108:2522).
/// Displays the navy backdrop, rotating red gradient spinner, and thank-you
/// message before automatically returning to the Lapor feed (node 523:1479).
class LaporUploadingScreen extends StatefulWidget {
  const LaporUploadingScreen({
    super.key,
    required this.authState,
    required this.photoAsset,
    required this.description,
    this.autoFinishDelay = const Duration(milliseconds: 1800),
  });

  final AppAuthState authState;
  final String photoAsset;
  final String description;
  final Duration autoFinishDelay;

  @override
  State<LaporUploadingScreen> createState() => _LaporUploadingScreenState();
}

class _LaporUploadingScreenState extends State<LaporUploadingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spinnerController;
  Timer? _finishTimer;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _spinnerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();

    _finishTimer = Timer(widget.autoFinishDelay, _completeUpload);
  }

  @override
  void dispose() {
    _finishTimer?.cancel();
    _spinnerController.dispose();
    super.dispose();
  }

  void _completeUpload() {
    if (_finished || !mounted) return;
    _finished = true;
    widget.authState.addReport(
      description: widget.description,
      imageAsset: widget.photoAsset,
    );
    // Pop back 3 routes (Uploading -> UploadForm -> SelectPhoto -> LaporFeed)
    var popped = 0;
    Navigator.of(context).popUntil((route) {
      if (popped >= 3 || route.isFirst) return true;
      popped++;
      return false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _completeUpload,
      child: Scaffold(
        backgroundColor: AppColors.primaryNavy,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RotationTransition(
                    turns: _spinnerController,
                    child: Image.asset(
                      AppAssets.spinnerRed,
                      width: 100,
                      height: 100,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 110),
                  const Text(
                    'Terimakasih atas laporan\nAnda, Silahkan tunggu\nbeberapa saat',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textWhite,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
