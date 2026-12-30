import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:uas_jir/core/state/app_state.dart';
import 'package:uas_jir/features/shell/main_shell_screen.dart';
import 'package:uas_jir/features/splash/splash_screen.dart';

void main() {
  setUpAll(() {
    // Avoid network fetches for Google Fonts during widget tests.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Splash Layer 1 animates to Layer 2 and completes on tap',
      (WidgetTester tester) async {
    var completed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: SplashScreen(
          onComplete: () => completed = true,
        ),
      ),
    );

    // Layer 1 shows initially; Layer 2 text is not rendered yet.
    expect(find.text('JIR'), findsNothing);

    // Advance past 1.8s delay + 1.667s Smart Animate duration.
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pump();

    expect(find.text('JIR'), findsOneWidget);
    expect(find.text('PANTAU\nBANJIR DAN\nKERUMUNAN'), findsOneWidget);

    await tester.tap(find.byType(SplashScreen));
    await tester.pump();
    expect(completed, isTrue);
  });

  testWidgets('Full navigation flow across Home, Lapor, Auth, Profile & Settings',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(402, 897);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final authState = AppAuthState();
    addTearDown(authState.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: MainShellScreen(authState: authState),
      ),
    );
    await tester.pump();

    // 3-home before login
    expect(find.text('APPLICATION'), findsOneWidget);
    expect(find.text('Peringatan'), findsOneWidget);
    expect(find.text('Curah Hujan Tinggi Berpotensi Banjir'), findsOneWidget);

    // Tap Lapor -> 7-lapor before login
    await tester.tap(find.text('Lapor'));
    await tester.pumpAndSettle();
    expect(find.text('Belum punya akun?'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    // Tap Register -> 5-register
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Selamat Datang Pengguna JIR'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);

    // Go back to Lapor, then tap Login -> 4-profile before login
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Sign In with Google'), findsOneWidget);

    // Tap Sign In with Google -> 6-profile after login
    await tester.tap(find.text('Sign In with Google'));
    await tester.pumpAndSettle();
    expect(find.text('Hi, Smoggy !'), findsOneWidget);
    expect(find.text('smoggy.mail@gmail.com'), findsOneWidget);

    // Tap Settings -> 7-setting
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Delete Account'), findsOneWidget);
    expect(find.text('Change Password'), findsOneWidget);

    // Tap Delete Account -> 8-delete acc modal
    await tester.tap(find.text('Delete Account'));
    await tester.pumpAndSettle();
    expect(find.text('DELETE ACCOUNT'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    // Tap Change Password -> 9-change password
    await tester.tap(find.text('Change Password'));
    await tester.pumpAndSettle();
    expect(find.text('Ubah Kata Sandi'), findsOneWidget);
    expect(find.text('Kata Sandi Baru'), findsOneWidget);
    expect(find.text('Konfirmasi Kata Sandi'), findsOneWidget);

    // Return to Profile via bottom nav Profil
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('About JIR'), findsOneWidget);

    // 10-about us
    await tester.tap(find.text('About JIR'));
    await tester.pumpAndSettle();
    expect(find.text('Tentang Kami'), findsOneWidget);
    expect(find.text('Tentang Jir'), findsOneWidget);
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    // 11-privacy policy
    await tester.tap(find.text('Privacy Policy'));
    await tester.pumpAndSettle();
    expect(find.text('Kebijakan Privasi'), findsOneWidget);
    expect(find.text('Kebijakan Privasi JIR'), findsOneWidget);
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    // 12-terms&condition
    await tester.tap(find.text('Terms Of Service'));
    await tester.pumpAndSettle();
    expect(find.text('Ketentuan Layanan'), findsOneWidget);
    expect(
      find.text('Syarat dan Ketentuan Layanan Penggunaan JIR'),
      findsOneWidget,
    );
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    // 13-logout modal
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Log Out?'), findsOneWidget);
    expect(find.text('Are you sure want to logout?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    // 18-notifikasi & 19-notifikasi via Notifikasi bottom tab
    await tester.tap(find.text('Notifikasi'));
    await tester.pumpAndSettle();
    expect(find.text('Peringatan Potensi Banjir di Area Anda'), findsOneWidget);
    expect(find.byKey(const Key('notifikasi_delete_button')), findsNothing);

    // Toggle to 19-notifikasi selection mode
    await tester.tap(find.byKey(const Key('notifikasi_edit_toggle')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('notifikasi_delete_button')), findsOneWidget);

    // Select first card & delete it
    await tester.tap(find.text('Peringatan Potensi Banjir di Area Anda'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('notifikasi_delete_button')));
    await tester.pumpAndSettle();
    expect(find.text('Peringatan Potensi Banjir di Area Anda'), findsNothing);

    // Return to Home while logged in -> test 14 -> 15 -> 16 -> 17a -> 17b Lapor flow
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lapor'));
    await tester.pumpAndSettle();

    // 14-lapor (empty feed with camera FAB)
    expect(find.text('Lapor'), findsOneWidget);
    await tester.tap(find.byKey(const Key('lapor_camera_fab')));
    await tester.pumpAndSettle();

    // 15-pilih foto untuk lapor
    expect(find.text('Lapor Baru'), findsOneWidget);
    expect(find.text('Foto Terakhir'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // 16-proses unggah lapor
    expect(find.text('Deskripsi:'), findsOneWidget);
    expect(find.text('Kirim'), findsOneWidget);
    await tester.tap(find.text('Kirim'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // 17a-unggah feeds lapor (loading)
    expect(
      find.text('Terimakasih atas laporan\nAnda, Silahkan tunggu\nbeberapa saat'),
      findsOneWidget,
    );

    // Complete upload -> 17b-unggah feeds lapor (feed card)
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();
    expect(find.text('Lapor saya'), findsOneWidget);
    expect(find.text('Menunggu'), findsOneWidget);

    // Return to Home -> test 24-fitur cctv -> 25-cctv detail -> 26-cctv detail warning
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CCTV'));
    await tester.pumpAndSettle();
    expect(find.text('Ayo Pantau !'), findsOneWidget);
    expect(find.text('Bundaran HI'), findsOneWidget);
    expect(find.text('Monumen Nasional'), findsOneWidget);

    // 25-cctv detail (Bundaran HI)
    await tester.tap(find.text('Bundaran HI'));
    await tester.pumpAndSettle();
    expect(find.text('CAM 01'), findsOneWidget);
    expect(find.text('CAM 02'), findsOneWidget);
    expect(find.text('Aksi Demo Para Demonstran'), findsNothing);

    // Back to 24-fitur cctv -> 26-cctv detail warning (Monumen Nasional)
    await tester.tap(find.byKey(const Key('jir_app_bar_back')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Monumen Nasional'));
    await tester.pumpAndSettle();
    expect(find.text('CAM 01'), findsOneWidget);
    expect(find.text('Aksi Demo Para Demonstran'), findsOneWidget);

    // Return to Home -> test 20-chatbot -> 21/22-chatbot text -> 23-chatbot audio
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('home_chatbot_fab')));
    await tester.pumpAndSettle();
    expect(find.text('Aku Suki'), findsOneWidget);
    expect(find.text('Mulai Chat'), findsOneWidget);

    // 21 & 22-chatbot text
    await tester.tap(find.text('Mulai Chat'));
    await tester.pumpAndSettle();
    expect(find.text('Update kondisi di jalan XXXXXX'), findsOneWidget);
    expect(find.text('Detail'), findsOneWidget);

    // 23-chatbot audio (uses repeating pulse animation -> pump instead of pumpAndSettle)
    await tester.tap(find.byKey(const Key('chatbot_mic_toggle')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Mendengarkan'), findsOneWidget);

    // Close Chatbot back to Home -> test 27 & 28 Banjir
    await tester.tap(find.byIcon(Icons.close).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close).last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Banjir'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('banjir_sheet_handle')));
    await tester.pumpAndSettle();
    expect(find.text('Banjir Hari Ini'), findsOneWidget);
    expect(find.text('Perubahan Ketinggian Air'), findsOneWidget);
    expect(find.text('180 cm'), findsOneWidget);

    // Return to Home -> test 29 Kerumunan
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pantau\nKerumunan'));
    await tester.pumpAndSettle();
    expect(find.text('Level Kerumunan'), findsOneWidget);
    expect(find.text('Gedung DPR'), findsWidgets);

    // Return to Home -> test 30 Peta -> 31 Pantauan Hari Ini -> 32 Banjir Cawang
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Peta'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('peta_sheet_handle')));
    await tester.pumpAndSettle();
    expect(find.text('Pantauan Hari Ini'), findsOneWidget);
    expect(find.text('Daerah Banjir'), findsOneWidget);

    await tester.tap(find.text('Cawang, Jakarta Timur').first);
    await tester.pumpAndSettle();
    expect(find.text('Cawang'), findsWidgets);
    expect(find.text('Perubahan Ketinggian Air'), findsOneWidget);

    // Return to Home -> test 34 Taman -> 35 Detail -> 36/37 Map -> 38/Banjir Directions -> 39 Start
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Taman'));
    await tester.pumpAndSettle();
    expect(find.text('GoGreen'), findsOneWidget);
    expect(find.text('Yuk, Cari Udara Segar'), findsOneWidget);
    expect(find.text('Taman Cattleya (780 M)'), findsOneWidget);

    // 35-taman detail + expandable Konsentrasi PM table
    await tester.tap(find.text('Taman Cattleya (780 M)'));
    await tester.pumpAndSettle();
    expect(find.text('Kelembaban'), findsOneWidget);
    expect(find.text('90%'), findsOneWidget);
    expect(find.text('Kualitas udara'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('taman_pm_toggle')));
    await tester.tap(find.byKey(const Key('taman_pm_toggle')));
    await tester.pumpAndSettle();
    expect(find.text('Konsentrasi PM'), findsOneWidget);
    expect(find.text('20:00'), findsOneWidget);
    expect(find.text('Kecilkan'), findsOneWidget);

    // 36-map taman -> expand to 37-map taman
    await tester.ensureVisible(
      find.byKey(const Key('taman_detail_lihat_peta')),
    );
    await tester.tap(find.byKey(const Key('taman_detail_lihat_peta')));
    await tester.pumpAndSettle();
    expect(find.text('Arah'), findsOneWidget);
    expect(find.text('Mulai'), findsOneWidget);
    expect(find.text('Buka 24 jam'), findsNothing);

    await tester.tap(find.byKey(const Key('taman_map_sheet_handle')));
    await tester.pumpAndSettle();
    expect(find.text('Buka 24 jam'), findsOneWidget);

    // 38-directions -> toggle Hindari Banjir route
    await tester.tap(find.byKey(const Key('taman_map_arah_button')));
    await tester.pumpAndSettle();
    expect(find.text('Jalan Kaki'), findsOneWidget);
    expect(
      find.text('Belok kanan ke arah jalan Jalan Manggis'),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const Key('taman_avoid_flood_toggle')));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Belok kanan ke arah jalan Jalan Jeruk untuk menghindari banjir',
      ),
      findsOneWidget,
    );

    // 39-start live navigation
    await tester.tap(find.byKey(const Key('taman_directions_start')));
    await tester.pumpAndSettle();
    expect(find.text('130 M'), findsOneWidget);
    expect(find.text('Dalam 130 Meter'), findsOneWidget);
    expect(find.text('Sampai Pada 12:05'), findsOneWidget);

    // Return to Home -> test 40-cuaca (logged in shows greeting + hourly & date pills)
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cuaca'));
    await tester.pumpAndSettle();
    expect(find.text('Meruya Selatan'), findsOneWidget);
    expect(find.text('Hello, Smoggy'), findsOneWidget);
    expect(find.text('27° C'), findsWidgets);
    expect(find.text('Cerah'), findsOneWidget);
    expect(find.text('27°/27° C'), findsOneWidget);
    expect(find.text('Hari ini'), findsOneWidget);
    expect(find.text('Jan\n30\n2025'), findsOneWidget);

    // Tap 01:00 hourly pill -> updates hero to 23° C / Berawan
    await tester.tap(find.text('01:00'));
    await tester.pumpAndSettle();
    expect(find.text('Berawan'), findsOneWidget);

    // Tap Jan 31 2025 date pill -> updates section title to Besok
    await tester.tap(find.text('Jan\n31\n2025'));
    await tester.pumpAndSettle();
    expect(find.text('Besok'), findsOneWidget);
  });
}
