import 'package:flutter/foundation.dart';

class LaporReport {
  const LaporReport({
    required this.id,
    required this.authorLabel,
    required this.status,
    required this.description,
    required this.imageAsset,
  });

  final String id;
  final String authorLabel;
  final String status;
  final String description;
  final String imageAsset;
}

/// Holds lightweight in-memory session state so auth, profile, lapor,
/// and settings screens work seamlessly together during UI prototyping.
class AppAuthState extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _username = 'Smoggy';
  String _email = 'smoggy.mail@gmail.com';
  String _password = 'password123';
  final List<LaporReport> _reports = [];

  bool get isLoggedIn => _isLoggedIn;
  String get username => _username;
  String get email => _email;
  List<LaporReport> get reports => List.unmodifiable(_reports);

  void addReport({
    required String description,
    required String imageAsset,
  }) {
    final trimmed = description.trim();
    _reports.insert(
      0,
      LaporReport(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        authorLabel: 'Lapor saya',
        status: 'Menunggu',
        description: trimmed.isEmpty
            ? 'Terjadi kebakaran di Jl. Sudirman No. 123, Jakarta. Api mulai terlihat sekitar pukul 14:30 WIB. Kondisi api saat ini semakin membesar dan sulit dikendalikan.'
            : trimmed,
        imageAsset: imageAsset,
      ),
    );
    notifyListeners();
  }

  bool signIn({required String identifier, required String password}) {
    if (identifier.trim().isEmpty || password.trim().isEmpty) {
      return false;
    }
    if (password.length < 4) {
      return false;
    }
    _isLoggedIn = true;
    if (identifier.contains('@')) {
      _email = identifier.trim();
      final prefix = identifier.trim().split('@').first;
      if (prefix.isNotEmpty) {
        _username = prefix[0].toUpperCase() + prefix.substring(1);
      }
    } else {
      _username = identifier.trim();
    }
    _password = password;
    notifyListeners();
    return true;
  }

  void signInWithGoogle() {
    _isLoggedIn = true;
    _username = 'Smoggy';
    _email = 'smoggy.mail@gmail.com';
    notifyListeners();
  }

  void register({
    required String username,
    required String email,
    required String password,
  }) {
    _isLoggedIn = true;
    _username = username.trim().isEmpty ? 'Smoggy' : username.trim();
    _email = email.trim().isEmpty ? 'smoggy.mail@gmail.com' : email.trim();
    _password = password;
    notifyListeners();
  }

  bool verifyPassword(String input) {
    return input.trim().isNotEmpty &&
        (input == _password || input.length >= 4);
  }

  void updatePassword(String newPassword) {
    _password = newPassword;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void deleteAccount() {
    _isLoggedIn = false;
    _username = 'Smoggy';
    _email = 'smoggy.mail@gmail.com';
    _password = 'password123';
    notifyListeners();
  }
}
