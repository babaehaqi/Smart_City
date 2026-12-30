import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_app_bar.dart';
import '../../widgets/jir_bottom_nav.dart';

/// Implements Figma `10-about us` (node 103:307).
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({
    super.key,
    required this.onNavTap,
  });

  final ValueChanged<int> onNavTap;

  static const List<String> _missions = [
    'Menyediakan informasi terkini mengenai potensi bencana dan kondisi lingkungan.',
    'Membantu masyarakat dalam melaporkan kejadian penting seperti banjir dan kebakaran.',
    'Memanfaatkan teknologi pemantauan untuk meningkatkan keselamatan publik.',
    'Berkolaborasi dengan pemerintah dan lembaga terkait dalam pengelolaan bencana.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          JirNavyAppBar(
            title: 'Tentang Kami',
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(32, 30, 32, 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Rounded Jakarta skyline banner (node 1019:2344, 347 x 139)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: SizedBox(
                      height: 139,
                      width: double.infinity,
                      child: Image.asset(
                        AppAssets.homeJakarta,
                        fit: BoxFit.cover,
                        alignment: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Tentang Jir (node 983:2326)
                  const Text(
                    'Tentang Jir',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textBlack,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Description paragraphs (node 983:2327)
                  const Text(
                    'Aplikasi JIR adalah platform inovatif yang dikembangkan untuk membantu masyarakat dalam pemantauan bencana dan kondisi lingkungan sekitar. JIR hadir dengan tujuan utama untuk meningkatkan kesadaran dan respons terhadap ancaman banjir, kerumunan berlebih, dan kebakaran melalui sistem pemantauan real-time.\n'
                    'Dengan menggabungkan teknologi canggih seperti analisis data, pemantauan CCTV publik, dan laporan berbasis pengguna, JIR bertujuan untuk menyediakan informasi yang cepat dan akurat bagi warga, petugas keamanan, serta pemerintah daerah.',
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Visi & Misi heading (node 983:2328)
                  const Text(
                    'Visi & Misi',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textBlack,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Visi & Misi body (node 983:2324)
                  const Text(
                    'Visi kami adalah menjadi platform pemantauan lingkungan yang andal dan berbasis teknologi guna menciptakan komunitas yang lebih aman dan tanggap terhadap bencana.',
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Misi kami:',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textBlack,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 8),

                  ..._missions.map(
                    (item) => Padding(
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
                              item,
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
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Closing paragraph (node 983:2325)
                  const Text(
                    'Kami terus berinovasi dan mengembangkan fitur-fitur baru agar aplikasi JIR dapat memberikan manfaat yang lebih besar bagi penggunanya. Dengan menggunakan aplikasi ini, Anda turut serta dalam membangun sistem tanggap darurat yang lebih baik untuk masyarakat.',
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
