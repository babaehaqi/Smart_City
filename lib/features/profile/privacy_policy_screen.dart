import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';

/// Implements Figma `11-privacy policy` (node 130:273).
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({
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
            title: 'Kebijakan Privasi',
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(32, 32, 32, 36),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Kebijakan Privasi JIR',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textBlack,
                    ),
                  ),
                  SizedBox(height: 8),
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
                    'Selamat datang di aplikasi JIR. Kami menghormati privasi Anda dan berkomitmen untuk melindungi data pribadi Anda. Kebijakan Privasi ini menjelaskan bagaimana kami mengumpulkan, menggunakan, mengungkapkan, dan melindungi informasi Anda saat menggunakan aplikasi JIR.',
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                      height: 1.35,
                    ),
                  ),
                  SizedBox(height: 24),

                  // Section 1
                  _SectionHeading('1. INFORMASI YANG KAMI KUMPULKAN'),
                  SizedBox(height: 12),
                  _BodyText(
                    'Kami dapat mengumpulkan informasi berikut untuk menyediakan layanan yang lebih baik:',
                  ),
                  SizedBox(height: 10),
                  _RichBullet(
                    lead: 'Informasi Pribadi. ',
                    body:
                        'Nama, email, nomor telepon, dan informasi lainnya yang Anda berikan secara langsung.',
                  ),
                  _RichBullet(
                    lead: 'Data Lokasi. ',
                    body:
                        'Untuk memantau dan memberikan informasi terkait banjir, kerumunan, dan kebakaran secara akurat, aplikasi JIR dapat mengakses lokasi Anda.',
                  ),
                  _RichBullet(
                    lead: 'Informasi Perangkat. ',
                    body:
                        'Tipe perangkat, sistem operasi, dan data teknis lainnya.',
                  ),
                  _RichBullet(
                    lead: 'Data Penggunaan. ',
                    body:
                        'Informasi tentang bagaimana Anda menggunakan aplikasi, seperti fitur yang sering digunakan.',
                  ),
                  SizedBox(height: 24),

                  // Section 2
                  _SectionHeading('2. PENGGUNAAN INFORMASI'),
                  SizedBox(height: 12),
                  _BodyText(
                    'Kami tidak akan menjual atau membagikan informasi pribadi Anda kepada pihak ketiga. Kami menggunakan informasi yang dikumpulkan untuk:',
                  ),
                  SizedBox(height: 10),
                  _PlainBullet(
                    'Menyediakan layanan pemantauan banjir, kerumunan, dan kebakaran.',
                  ),
                  _PlainBullet(
                    'Memproses dan menindaklanjuti laporan yang Anda kirimkan.',
                  ),
                  _PlainBullet(
                    'Meningkatkan pengalaman pengguna dengan pengembangan fitur yang lebih baik.',
                  ),
                  _PlainBullet(
                    'Mematuhi ketentuan hukum yang berlaku.',
                  ),
                  SizedBox(height: 24),

                  // Section 3
                  _SectionHeading('3. KEAMANAN DATA'),
                  SizedBox(height: 12),
                  _BodyText(
                    'Kami menerapkan langkah-langkah keamanan yang sesuai untuk melindungi data Anda dari akses tidak sah, perubahan, atau pengungkapan yang tidak diizinkan. Anda memiliki hak untuk:',
                  ),
                  SizedBox(height: 10),
                  _PlainBullet(
                    'Mengakses, memperbarui, atau menghapus data pribadi Anda.',
                  ),
                  _PlainBullet(
                    'Menonaktifkan akses lokasi kapan saja melalui pengaturan perangkat Anda.',
                  ),
                  _PlainBullet(
                    'Menarik persetujuan penggunaan data kapan saja.',
                  ),
                  SizedBox(height: 24),

                  // Section 4
                  _SectionHeading('4. HUBUNGI KAMI'),
                  SizedBox(height: 12),
                  _BodyText(
                    'Jika Anda memiliki pertanyaan atau permintaan terkait kebijakan privasi ini, silakan hubungi kami di:',
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Email: aduanjaki@gmail.com\n'
                    'Telepon: 11111222\n'
                    'Alamat: Mercu Buana',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                      height: 1.45,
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

class _SectionHeading extends StatelessWidget {
  const _SectionHeading(this.text);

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

class _BodyText extends StatelessWidget {
  const _BodyText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w300,
        color: AppColors.textBlack,
        height: 1.35,
      ),
    );
  }
}

class _PlainBullet extends StatelessWidget {
  const _PlainBullet(this.text);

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

class _RichBullet extends StatelessWidget {
  const _RichBullet({
    required this.lead,
    required this.body,
  });

  final String lead;
  final String body;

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
            child: Text.rich(
              TextSpan(
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w300,
                  color: AppColors.textBlack,
                  height: 1.35,
                ),
                children: [
                  TextSpan(
                    text: lead,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  TextSpan(text: body),
                ],
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}
