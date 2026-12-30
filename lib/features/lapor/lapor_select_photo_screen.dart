import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'lapor_upload_form_screen.dart';

/// Implements Figma `15-pilih foto untuk lapor` (node 567:1991).
class LaporSelectPhotoScreen extends StatefulWidget {
  const LaporSelectPhotoScreen({
    super.key,
    required this.authState,
    required this.onNavTap,
  });

  final AppAuthState authState;
  final ValueChanged<int> onNavTap;

  @override
  State<LaporSelectPhotoScreen> createState() => _LaporSelectPhotoScreenState();
}

class _LaporSelectPhotoScreenState extends State<LaporSelectPhotoScreen> {
  // -1 means default hero city skyline preview; 0..19 corresponds to gallery tiles
  int _selectedIndex = -1;

  String get _previewAsset {
    if (_selectedIndex == -1) return AppAssets.laporCity;
    if (_selectedIndex == 0) return AppAssets.laporFire;
    return AppAssets.laporGalleryPhotos[_selectedIndex];
  }

  String get _assetForNextStep {
    if (_selectedIndex <= 0) return AppAssets.laporFire;
    return AppAssets.laporGalleryPhotos[_selectedIndex];
  }

  void _handleNext() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LaporUploadFormScreen(
          authState: widget.authState,
          selectedPhotoAsset: _assetForNextStep,
          onNavTap: widget.onNavTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          // Navy AppBar with X close, "Lapor Baru", and red-orange "Next"
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.primaryNavy,
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowColor,
                  offset: Offset(0, 4),
                  blurRadius: 4,
                ),
              ],
            ),
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: 76,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: const Icon(
                          Icons.close,
                          color: AppColors.textWhite,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Lapor Baru',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textWhite,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: _handleNext,
                        child: const Text(
                          'Next',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFE44C3B),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Preview photo + "Foto Terakhir" bar + overlapping Camera FAB
          SizedBox(
            height: 292,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Top preview photo (height 257)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: 257,
                  child: Image.asset(
                    _previewAsset,
                    fit: BoxFit.cover,
                  ),
                ),

                // Dark slate "Foto Terakhir" bar (height 35)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 257,
                  height: 35,
                  child: Container(
                    color: AppColors.primarySlate,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    alignment: Alignment.centerLeft,
                    child: const Text(
                      'Foto Terakhir',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ),
                ),

                // Overlapping circular camera FAB on the right (node 567:2208)
                Positioned(
                  right: 8,
                  top: 228,
                  child: GestureDetector(
                    onTap: () {
                      setState(() => _selectedIndex = 0);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Foto kamera dipilih'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    child: SvgPicture.asset(
                      AppAssets.icCameraFab,
                      width: 60,
                      height: 60,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 5-column gallery photo grid (4 rows x 5 cols = 20 photos)
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                mainAxisSpacing: 1,
                crossAxisSpacing: 1,
                childAspectRatio: 1.0,
              ),
              itemCount: AppAssets.laporGalleryPhotos.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        AppAssets.laporGalleryPhotos[index],
                        fit: BoxFit.cover,
                      ),
                      if (isSelected)
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.accentOrange,
                              width: 3,
                            ),
                            color: Colors.black.withValues(alpha: 0.15),
                          ),
                        ),
                    ],
                  ),
                );
              },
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
