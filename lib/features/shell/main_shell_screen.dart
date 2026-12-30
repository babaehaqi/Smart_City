import 'package:flutter/material.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/jir_bottom_nav.dart';
import '../auth/login_screen.dart';
import '../auth/register_screen.dart';
import '../banjir/banjir_screen.dart';
import '../cctv/cctv_list_screen.dart';
import '../chatbot/chatbot_welcome_screen.dart';
import '../cuaca/cuaca_screen.dart';
import '../home/home_screen.dart';
import '../kerumunan/kerumunan_screen.dart';
import '../lapor/lapor_before_login_screen.dart';
import '../lapor/lapor_feed_screen.dart';
import '../notifications/notifikasi_screen.dart';
import '../peta/peta_screen.dart';
import '../profile/about_us_screen.dart';
import '../profile/logout_dialog.dart';
import '../profile/privacy_policy_screen.dart';
import '../profile/profile_screen.dart';
import '../profile/terms_screen.dart';
import '../settings/change_password_screen.dart';
import '../settings/settings_screen.dart';
import '../taman/taman_home_screen.dart';

/// Main application shell managing the 4 bottom tabs and navigation flows
/// across all implemented JIR screens:
/// - 3-home before login
/// - 4-profile before login (Login)
/// - 5-register (Register)
/// - 6-profile after login (Profile)
/// - 7-lapor before login (Lapor gate)
/// - 7-setting (Settings)
/// - 8-delete acc (Delete Account modal)
/// - 9-change password (Change Password)
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({
    super.key,
    required this.authState,
    this.initialIndex = 0,
  });

  final AppAuthState authState;
  final int initialIndex;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  void _navigateToTabFromSubPage(BuildContext subContext, int index) {
    Navigator.of(subContext).popUntil((route) => route.isFirst);
    setState(() => _currentIndex = index);
  }

  void _openRegisterScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => RegisterScreen(
          authState: widget.authState,
          onRegisterSuccess: () {
            Navigator.of(routeContext).popUntil((route) => route.isFirst);
            setState(() => _currentIndex = 3);
          },
        ),
      ),
    );
  }

  void _openLoginScreenFromSubPage() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => LoginScreen(
          authState: widget.authState,
          showBackButton: true,
          onSignUpTap: () {
            Navigator.of(routeContext).push(
              MaterialPageRoute<void>(
                builder: (regContext) => RegisterScreen(
                  authState: widget.authState,
                  onRegisterSuccess: () {
                    Navigator.of(regContext).popUntil((r) => r.isFirst);
                    setState(() => _currentIndex = 3);
                  },
                ),
              ),
            );
          },
          onLoginSuccess: () {
            Navigator.of(routeContext).popUntil((route) => route.isFirst);
            setState(() => _currentIndex = 3);
          },
        ),
      ),
    );
  }

  void _openBanjirScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (banjirContext) => BanjirScreen(
          onNavTap: (index) => _navigateToTabFromSubPage(banjirContext, index),
        ),
      ),
    );
  }

  void _openKerumunanScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (kContext) => KerumunanScreen(
          onNavTap: (index) => _navigateToTabFromSubPage(kContext, index),
        ),
      ),
    );
  }

  void _openPetaScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (petaContext) => PetaScreen(
          onNavTap: (index) => _navigateToTabFromSubPage(petaContext, index),
        ),
      ),
    );
  }

  void _openTamanScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (tamanContext) => TamanHomeScreen(
          onNavTap: (index) => _navigateToTabFromSubPage(tamanContext, index),
        ),
      ),
    );
  }

  void _openCuacaScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (cuacaContext) => CuacaScreen(
          authState: widget.authState,
          onNavTap: (index) => _navigateToTabFromSubPage(cuacaContext, index),
        ),
      ),
    );
  }

  void _openCctvScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (cctvContext) => CctvListScreen(
          onNavTap: (index) => _navigateToTabFromSubPage(cctvContext, index),
        ),
      ),
    );
  }

  void _openChatbotScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatbotWelcomeScreen(authState: widget.authState),
      ),
    );
  }

  void _openLaporScreen() {
    if (widget.authState.isLoggedIn) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (laporContext) => LaporFeedScreen(
            authState: widget.authState,
            onNavTap: (index) => _navigateToTabFromSubPage(laporContext, index),
          ),
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (laporContext) => LaporBeforeLoginScreen(
          onRegisterTap: _openRegisterScreen,
          onLoginTap: _openLoginScreenFromSubPage,
          onNavTap: (index) => _navigateToTabFromSubPage(laporContext, index),
        ),
      ),
    );
  }

  void _openAboutUsScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => AboutUsScreen(
          onNavTap: (index) => _navigateToTabFromSubPage(routeContext, index),
        ),
      ),
    );
  }

  void _openPrivacyPolicyScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => PrivacyPolicyScreen(
          onNavTap: (index) => _navigateToTabFromSubPage(routeContext, index),
        ),
      ),
    );
  }

  void _openTermsScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => TermsScreen(
          onNavTap: (index) => _navigateToTabFromSubPage(routeContext, index),
        ),
      ),
    );
  }

  Future<void> _handleLogoutTap() async {
    final confirmed = await showLogoutDialog(context: context);
    if (confirmed == true) {
      widget.authState.logout();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Berhasil logout')),
        );
      }
    }
  }

  void _openSettingsScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (settingsContext) => SettingsScreen(
          authState: widget.authState,
          onChangePasswordTap: () {
            Navigator.of(settingsContext).push(
              MaterialPageRoute<void>(
                builder: (cpContext) => ChangePasswordScreen(
                  authState: widget.authState,
                  onNavTap: (index) =>
                      _navigateToTabFromSubPage(cpContext, index),
                ),
              ),
            );
          },
          onAccountDeleted: () {
            Navigator.of(settingsContext).popUntil((r) => r.isFirst);
            setState(() => _currentIndex = 3);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Akun berhasil dihapus')),
            );
          },
          onNavTap: (index) =>
              _navigateToTabFromSubPage(settingsContext, index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.authState,
      builder: (context, _) {
        final isLoggedIn = widget.authState.isLoggedIn;
        final hideBottomNav = _currentIndex == 3 && !isLoggedIn;

        Widget body;
        switch (_currentIndex) {
          case 0:
            body = HomeScreen(
              onLaporTap: _openLaporScreen,
              onCctvTap: _openCctvScreen,
              onChatbotTap: _openChatbotScreen,
              onBanjirTap: _openBanjirScreen,
              onKerumunanTap: _openKerumunanScreen,
              onPetaTap: _openPetaScreen,
              onTamanTap: _openTamanScreen,
              onCuacaTap: _openCuacaScreen,
            );
          case 1:
            body = const _PlaceholderTab(
              title: 'Aktivitas',
              icon: Icons.article_outlined,
              subtitle: 'Daftar aktivitas laporan akan tampil di sini.',
            );
          case 2:
            body = NotifikasiScreen(
              onBackTap: () => _switchTab(0),
            );
          case 3:
          default:
            body = isLoggedIn
                ? ProfileScreen(
                    authState: widget.authState,
                    onSettingsTap: _openSettingsScreen,
                    onLogoutTap: _handleLogoutTap,
                    onInfoMenuTap: (label) {
                      switch (label) {
                        case 'About JIR':
                          _openAboutUsScreen();
                        case 'Privacy Policy':
                          _openPrivacyPolicyScreen();
                        case 'Terms Of Service':
                          _openTermsScreen();
                      }
                    },
                  )
                : LoginScreen(
                    authState: widget.authState,
                    showBackButton: true,
                    onBack: () => setState(() => _currentIndex = 0),
                    onSignUpTap: _openRegisterScreen,
                    onLoginSuccess: () => setState(() => _currentIndex = 3),
                  );
        }

        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: body,
          bottomNavigationBar: hideBottomNav
              ? null
              : JirBottomNav(
                  currentIndex: _currentIndex,
                  onTap: _switchTab,
                ),
        );
      },
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({
    required this.title,
    required this.icon,
    required this.subtitle,
  });

  final String title;
  final IconData icon;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryNavy,
        foregroundColor: AppColors.textWhite,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 56, color: AppColors.primaryNavy),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.primarySlate,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
