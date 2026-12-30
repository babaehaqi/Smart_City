import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'lapor_select_photo_screen.dart';

/// Implements Figma `14-lapor` (empty feed, node 567:1894) and
/// `17-unggah feeds lapor` (populated feed, node 523:1479).
class LaporFeedScreen extends StatelessWidget {
  const LaporFeedScreen({
    super.key,
    required this.authState,
    required this.onNavTap,
  });

  final AppAuthState authState;
  final ValueChanged<int> onNavTap;

  void _openCreateReportFlow(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LaporSelectPhotoScreen(
          authState: authState,
          onNavTap: onNavTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: authState,
      builder: (context, _) {
        final reports = authState.reports;

        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: Column(
            children: [
              JirNavyAppBar(
                title: 'Lapor',
                onBack: () => Navigator.of(context).maybePop(),
              ),
              Expanded(
                child: Stack(
                  children: [
                    if (reports.isEmpty)
                      const SizedBox.expand()
                    else
                      ListView.separated(
                        padding: const EdgeInsets.fromLTRB(25, 36, 25, 100),
                        itemCount: reports.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 18),
                        itemBuilder: (context, index) => _LaporFeedCard(
                          report: reports[index],
                        ),
                      ),

                    // Bottom-right circular camera FAB (node 567:1925 / 567:1745)
                    Positioned(
                      right: 25,
                      bottom: 18,
                      child: GestureDetector(
                        key: const Key('lapor_camera_fab'),
                        onTap: () => _openCreateReportFlow(context),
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
            ],
          ),
          bottomNavigationBar: JirBottomNav(
            currentIndex: -1,
            onTap: onNavTap,
          ),
        );
      },
    );
  }
}

class _LaporFeedCard extends StatefulWidget {
  const _LaporFeedCard({required this.report});

  final LaporReport report;

  @override
  State<_LaporFeedCard> createState() => _LaporFeedCardState();
}

class _LaporFeedCardState extends State<_LaporFeedCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFF8A94A6),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header: avatar + "Lapor saya" + clock icon + "Menunggu"
          Row(
            children: [
              ClipOval(
                child: Image.asset(
                  AppAssets.profileAvatar,
                  width: 36,
                  height: 36,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.report.authorLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textBlack,
                  ),
                ),
              ),
              const Icon(
                Icons.access_time,
                size: 18,
                color: AppColors.primarySlate,
              ),
              const SizedBox(width: 5),
              Text(
                widget.report.status,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primarySlate,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(
            height: 1,
            thickness: 1,
            color: Color(0xFF9EA8B8),
          ),
          const SizedBox(height: 8),

          // Description with expandable "lihat selengkapnya..."
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text.rich(
                TextSpan(
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textBlack,
                    height: 1.35,
                  ),
                  children: [
                    TextSpan(text: '${widget.report.description} '),
                    TextSpan(
                      text: _expanded
                          ? 'tutup'
                          : 'lihat selengkapnya...',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                maxLines: _expanded ? null : 4,
                overflow:
                    _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Report image
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 132,
                width: double.infinity,
                child: Image.asset(
                  widget.report.imageAsset,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
