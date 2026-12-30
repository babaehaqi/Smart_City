import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';

/// Implements Figma `12-terms&condition` (node 133:362).
class TermsScreen extends StatelessWidget {
  const TermsScreen({
    super.key,
    required this.onNavTap,
  });

  final ValueChanged<int> onNavTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: 'Ketentuan Layanan',
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(32, 32, 32, 36),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Syarat dan Ketentuan Layanan Penggunaan JIR',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textBlack,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Terakhir Diperbarui: 12 Februari 2025',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Dengan menggunakan aplikasi JIR, Anda setuju untuk mematuhi syarat dan ketentuan berikut:',
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                      height: 1.35,
                    ),
                  ),
                  SizedBox(height: 26),

                  // Section 1
                  _TermsHeading('1. PENGGUNAAN LAYANAN'),
                  SizedBox(height: 12),
                  _TermsBullet(
                    'Aplikasi JIR hanya boleh digunakan untuk tujuan pemantauan banjir, kerumunan, dan kebakaran.',
                  ),
                  _TermsBullet(
                    'Pengguna dilarang menyalahgunakan layanan untuk tujuan yang melanggar hukum atau mengganggu keamanan publik.',
                  ),
                  SizedBox(height: 24),

                  // Section 2
                  _TermsHeading('2. HAK DAN KEWAJIBAN PENGGUNA'),
                  SizedBox(height: 12),
                  _TermsBullet(
                    'Pengguna bertanggung jawab atas kebenaran data yang diberikan.',
                  ),
                  _TermsBullet(
                    'Pengguna wajib menjaga kerahasiaan akun dan kata sandi mereka.',
                  ),
                  _TermsBullet(
                    'Pengguna dilarang mengunggah konten yang melanggar hukum atau hak pihak ketiga.',
                  ),
                  SizedBox(height: 24),

                  // Section 3
                  _TermsHeading('3. BATASAN TANGGUNG JAWAB'),
                  SizedBox(height: 12),
                  _TermsBullet(
                    'Aplikasi JIR tidak bertanggung jawab atas kesalahan data atau keterlambatan informasi dari pihak ketiga.',
                  ),
                  _TermsBullet(
                    'Kami tidak bertanggung jawab atas kehilangan atau kerusakan yang diakibatkan oleh penggunaan aplikasi ini.',
                  ),
                  SizedBox(height: 24),

                  // Section 4
                  _TermsHeading('4. PENGHENTIAN LAYANAN'),
                  SizedBox(height: 12),
                  Text(
                    'Kami berhak menghentikan akses pengguna yang melanggar kebijakan ini tanpa pemberitahuan sebelumnya.',
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: JirBottomNav(
        currentIndex: 3,
        onTap: onNavTap,
      ),
    );
  }
}

class _TermsHeading extends StatelessWidget {
  const _TermsHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.textBlack,
      ),
    );
  }
}

class _TermsBullet extends StatelessWidget {
  const _TermsBullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '•  ',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textBlack,
              height: 1.35,
            ),
          ),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w300,
                color: AppColors.textBlack,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
