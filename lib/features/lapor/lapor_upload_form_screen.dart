import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_bottom_nav.dart';
import 'lapor_uploading_screen.dart';

/// Implements Figma `16-proses unggah lapor` (node 567:2212).
class LaporUploadFormScreen extends StatefulWidget {
  const LaporUploadFormScreen({
    super.key,
    required this.authState,
    required this.selectedPhotoAsset,
    required this.onNavTap,
  });

  final AppAuthState authState;
  final String selectedPhotoAsset;
  final ValueChanged<int> onNavTap;

  @override
  State<LaporUploadFormScreen> createState() => _LaporUploadFormScreenState();
}

class _LaporUploadFormScreenState extends State<LaporUploadFormScreen> {
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LaporUploadingScreen(
          authState: widget.authState,
          photoAsset: widget.selectedPhotoAsset,
          description: _descriptionController.text,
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
          // Navy AppBar with X close + "Lapor Baru"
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
                    ],
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(30, 42, 30, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Selected photo preview (336 x 177, rounded 10)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      height: 177,
                      width: double.infinity,
                      child: Image.asset(
                        widget.selectedPhotoAsset,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Label: Deskripsi:
                  const Text(
                    'Deskripsi:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primarySlate,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Multiline description box (height 149)
                  Container(
                    height: 149,
                    decoration: BoxDecoration(
                      color: AppColors.scaffoldBackground,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: const Color(0xFF9EB0C0),
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _descriptionController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textBlack,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(12),
                        hintText: 'Tulis deskripsi kejadian di sini...',
                        hintStyle: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 76),

                  // Centered Kirim button (236 x 42, node 570:1793)
                  Center(
                    child: SizedBox(
                      width: 236,
                      height: 44,
                      child: ElevatedButton(
                        onPressed: _handleSubmit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryNavy,
                          foregroundColor: AppColors.textWhite,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Kirim',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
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
        currentIndex: -1,
        onTap: widget.onNavTap,
      ),
    );
  }
}
