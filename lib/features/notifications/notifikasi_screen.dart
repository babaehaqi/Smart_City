import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';

enum _NotifIconType { siren, info, thermometer }

class _NotificationItem {
  const _NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timeAgo,
    required this.iconType,
  });

  final String id;
  final String title;
  final String message;
  final String timeAgo;
  final _NotifIconType iconType;
}

/// Implements Figma `18-notifikasi` (normal view, node 144:356) and
/// `19-notifikasi` (selection/delete mode, node 146:706).
class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({
    super.key,
    required this.onBackTap,
  });

  final VoidCallback onBackTap;

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  static const Color _titleRed = Color(0xFFD9453A);
  static const Color _cardBg = Color(0xFFECEEF2);

  bool _isEditMode = false;
  final Set<String> _selectedIds = {};

  final List<_NotificationItem> _items = [
    const _NotificationItem(
      id: 'notif-1',
      title: 'Peringatan Potensi Banjir di Area Anda',
      message:
          'Hati-hati! Curah hujan tinggi diprediksi pada 14:00 WIB di area Anda. Waspadai genangan air dan cari jalur alternatif.',
      timeAgo: '1 hari yang lalu',
      iconType: _NotifIconType.siren,
    ),
    const _NotificationItem(
      id: 'notif-2',
      title: 'Peringatan Aksi Demo di Lokasi Terdekat',
      message:
          'Aksi demo besar terdeteksi di sekitar Kantor Gubernur. Hindari area tersebut untuk menghindari kemacetan dan risiko keamanan.',
      timeAgo: '1 hari yang lalu',
      iconType: _NotifIconType.siren,
    ),
    const _NotificationItem(
      id: 'notif-3',
      title: 'Nikmati Udara Segar di Taman Hijau',
      message:
          'Cuaca cerah hari ini. Kunjungi Taman Kota di dekat Anda untuk berolahraga atau bersantai',
      timeAgo: '1 hari yang lalu',
      iconType: _NotifIconType.info,
    ),
    const _NotificationItem(
      id: 'notif-4',
      title: 'Prakiraan Cuaca Hari Ini',
      message:
          'Cuaca hari ini cerah dengan suhu 30°C. Pastikan Anda tetap terhidrasi jika beraktivitas di luar ruangan.',
      timeAgo: '1 hari yang lalu',
      iconType: _NotifIconType.thermometer,
    ),
  ];

  void _toggleEditMode() {
    setState(() {
      _isEditMode = !_isEditMode;
      if (!_isEditMode) {
        _selectedIds.clear();
      }
    });
  }

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _deleteSelected() {
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih notifikasi yang ingin dihapus terlebih dahulu'),
          duration: Duration(seconds: 1),
        ),
      );
      return;
    }

    final count = _selectedIds.length;
    setState(() {
      _items.removeWhere((item) => _selectedIds.contains(item.id));
      _selectedIds.clear();
      if (_items.isEmpty) {
        _isEditMode = false;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$count notifikasi berhasil dihapus'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  String _iconAsset(_NotifIconType type) {
    switch (type) {
      case _NotifIconType.siren:
        return AppAssets.icNotifSiren;
      case _NotifIconType.info:
        return AppAssets.icNotifInfo;
      case _NotifIconType.thermometer:
        return AppAssets.icNotifTemp;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          // Header bar matching 18-notifikasi & 19-notifikasi
          Container(
            color: AppColors.scaffoldBackground,
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 12, 20, 14),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: widget.onBackTap,
                          icon: const Icon(
                            Icons.arrow_back,
                            color: _titleRed,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Expanded(
                          child: Text(
                            'Notifikasi',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: _titleRed,
                            ),
                          ),
                        ),

                        // Custom navy + orange pill toggle switch (Component 11)
                        GestureDetector(
                          key: const Key('notifikasi_edit_toggle'),
                          onTap: _toggleEditMode,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 40,
                            height: 20,
                            padding: const EdgeInsets.all(2.5),
                            decoration: BoxDecoration(
                              color: AppColors.menuNavy,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: _isEditMode
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              width: 15,
                              height: 15,
                              decoration: const BoxDecoration(
                                color: AppColors.accentOrange,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),

                        // Trash button visible in 19-notifikasi mode (node 146:803)
                        if (_isEditMode) ...[
                          const SizedBox(width: 12),
                          GestureDetector(
                            key: const Key('notifikasi_delete_button'),
                            onTap: _deleteSelected,
                            child: SvgPicture.asset(
                              AppAssets.icDeleteAcc,
                              width: 24,
                              height: 25,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const Divider(
                    height: 1.5,
                    thickness: 1.5,
                    color: AppColors.menuNavy,
                  ),
                ],
              ),
            ),
          ),

          // Notification list
          Expanded(
            child: _items.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada notifikasi',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.primarySlate,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                    itemCount: _items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 18),
                    itemBuilder: (context, index) {
                      final item = _items[index];
                      final isSelected = _selectedIds.contains(item.id);
                      return _NotificationCard(
                        item: item,
                        iconAsset: _iconAsset(item.iconType),
                        cardColor: _cardBg,
                        isEditMode: _isEditMode,
                        isSelected: isSelected,
                        onTap: _isEditMode
                            ? () => _toggleSelection(item.id)
                            : null,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.iconAsset,
    required this.cardColor,
    required this.isEditMode,
    required this.isSelected,
    this.onTap,
  });

  final _NotificationItem item;
  final String iconAsset;
  final Color cardColor;
  final bool isEditMode;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 16, 12),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left column: category icon at top, selection checkbox at bottom (19-notifikasi)
              SizedBox(
                width: 30,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: SvgPicture.asset(
                        iconAsset,
                        width: 24,
                        height: 24,
                      ),
                    ),
                    if (isEditMode)
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.menuNavy
                              : Colors.transparent,
                          border: Border.all(
                            color: AppColors.menuNavy,
                            width: 1.8,
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                size: 14,
                                color: AppColors.textWhite,
                              )
                            : null,
                      )
                    else
                      const SizedBox(height: 20),
                  ],
                ),
              ),
              const SizedBox(width: 14),

              // Right column: title, body text, and bottom-right timestamp
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.message,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBlack,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        item.timeAgo,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textBlack,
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
    );
  }
}
