import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'taman_directions_screen.dart';
import 'taman_model.dart';
import 'taman_navigation_screen.dart';

/// Implements Figma `36-map taman` (collapsed sheet, node 983:2333) and
/// `37-map taman` (expanded sheet showing full address & hours, node 1019:2238).
class TamanMapScreen extends StatefulWidget {
  const TamanMapScreen({
    super.key,
    required this.park,
    required this.onNavTap,
    this.initiallyExpanded = false,
  });

  final TamanItem park;
  final ValueChanged<int> onNavTap;
  final bool initiallyExpanded;

  @override
  State<TamanMapScreen> createState() => _TamanMapScreenState();
}

class _TamanMapScreenState extends State<TamanMapScreen> {
  late final TextEditingController _searchController;
  late TamanItem _selectedPark;
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _selectedPark = widget.park;
    _isExpanded = widget.initiallyExpanded;
    _searchController = TextEditingController(text: _selectedPark.name);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return;
    final match = TamanCatalog.parks.where(
      (p) => p.name.toLowerCase().contains(q),
    );
    if (match.isNotEmpty) {
      setState(() => _selectedPark = match.first);
    }
  }

  void _openDirections() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TamanDirectionsScreen(
          park: _selectedPark,
          onNavTap: widget.onNavTap,
        ),
      ),
    );
  }

  void _openNavigation() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TamanNavigationScreen(
          park: _selectedPark,
          transport: TamanCatalog.transportOptions.first,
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
          JirNavyAppBar(
            title: _selectedPark.name,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: Stack(
              children: [
                // Interactive Jakarta Map (node 983:2352)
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
                        // Selected park marker + chip (nodes 983:2421 & 983:2423)
                        Align(
                          alignment: _selectedPark.pinAlignment,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryNavy,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.textWhite,
                                    width: 2.5,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: AppColors.shadowColor,
                                      blurRadius: 6,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.park_rounded,
                                  size: 18,
                                  color: AppColors.textWhite,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.textWhite,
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
                                  _selectedPark.mapChipLabel,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textHeading,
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

                // Floating search pill (node 983:2357)
                Positioned(
                  top: 18,
                  left: 24,
                  right: 24,
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.textWhite,
                      borderRadius: BorderRadius.circular(21),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.shadowColor,
                          offset: Offset(0, 3),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onSubmitted: _handleSearch,
                      onChanged: _handleSearch,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textHeading,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        prefixIcon: Icon(
                          Icons.search,
                          size: 20,
                          color: AppColors.primaryNavy,
                        ),
                        hintText: 'Cari taman...',
                        contentPadding: EdgeInsets.symmetric(vertical: 11),
                      ),
                    ),
                  ),
                ),

                // Expandable bottom sheet: 36-map taman (collapsed) <-> 37-map taman (expanded)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _buildBottomSheet(),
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

  Widget _buildBottomSheet() {
    return GestureDetector(
      onVerticalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity < -120 && !_isExpanded) {
          setState(() => _isExpanded = true);
        } else if (velocity > 120 && _isExpanded) {
          setState(() => _isExpanded = false);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
        decoration: const BoxDecoration(
          color: AppColors.textWhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x33000000),
              offset: Offset(0, -3),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Drag handle (nodes 983:2364 & 1019:2268)
            Center(
              child: GestureDetector(
                key: const Key('taman_map_sheet_handle'),
                onTap: () => setState(() => _isExpanded = !_isExpanded),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 6,
                  ),
                  child: Container(
                    width: 88,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD0D5DD),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Title + distance
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    _selectedPark.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textHeading,
                    ),
                  ),
                ),
                Text(
                  _selectedPark.distanceText,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textHeading,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Arah + Mulai buttons + ETA (nodes 1019:2321, 1019:2322, 1019:2316)
            Row(
              children: [
                ElevatedButton(
                  key: const Key('taman_map_arah_button'),
                  onPressed: _openDirections,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryNavy,
                    foregroundColor: AppColors.textWhite,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 6,
                    ),
                    minimumSize: const Size(68, 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 1,
                  ),
                  child: const Text(
                    'Arah',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  key: const Key('taman_map_mulai_button'),
                  onPressed: _openNavigation,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryNavy,
                    foregroundColor: AppColors.textWhite,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 6,
                    ),
                    minimumSize: const Size(68, 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 1,
                  ),
                  child: const Text(
                    'Mulai',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
                const Spacer(),
                Text(
                  _selectedPark.walkDurationText,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primarySlate,
                  ),
                ),
              ],
            ),

            // Expanded info for 37-map taman (full address + opening hours)
            if (_isExpanded) ...[
              const SizedBox(height: 16),
              const Divider(height: 1, color: AppColors.divider),
              const SizedBox(height: 14),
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
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _selectedPark.address,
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
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    size: 20,
                    color: AppColors.primaryNavy,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _selectedPark.openingHours,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textHeading,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
