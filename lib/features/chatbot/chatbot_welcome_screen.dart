import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import 'chatbot_audio_screen.dart';
import 'chatbot_chat_screen.dart';

/// Implements Figma `20-chatbot tampilan utama` (node 386:998).
class ChatbotWelcomeScreen extends StatelessWidget {
  const ChatbotWelcomeScreen({
    super.key,
    required this.authState,
  });

  final AppAuthState authState;

  void _openTextChat(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatbotChatScreen(authState: authState),
      ),
    );
  }

  void _openAudioChat(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatbotAudioScreen(authState: authState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Soft pastel blue background orbs matching Figma Ellipse 35/36/37
          const ChatbotGlowBackground(topOffset: 90),

          SafeArea(
            child: Column(
              children: [
                // Top-left close button (node 386:1086)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16, top: 8),
                    child: IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(
                        Icons.close,
                        color: AppColors.textHeading,
                        size: 26,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        const SizedBox(height: 36),

                        // Greeting: Hallo / Aku Suki (nodes 386:1059 & 386:1063)
                        const Text(
                          'Hallo',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textHeading,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Aku Suki',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textHeading,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Centered Suki robot mascot (node 386:1061)
                        const SukiRobotArtwork(width: 205, height: 225),
                        const SizedBox(height: 14),

                        // Subtitle (nodes 386:1065, 411:1080, 411:1082)
                        const Text(
                          'Asisten anda untuk\nmendeteksi banjir\ndan kerumunan',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textHeading,
                            height: 1.32,
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Navy "Mulai Chat" CTA button (node 386:1082, 182x58)
                        SizedBox(
                          width: 182,
                          height: 58,
                          child: ElevatedButton(
                            onPressed: () => _openTextChat(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryNavy,
                              foregroundColor: AppColors.textWhite,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Mulai Chat',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Circular orange-bordered mic button (node 408:1048, 57x57)
                        GestureDetector(
                          key: const Key('chatbot_welcome_mic'),
                          onTap: () => _openAudioChat(context),
                          child: Container(
                            width: 57,
                            height: 57,
                            decoration: BoxDecoration(
                              color: AppColors.scaffoldBackground,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFE45835),
                                width: 1.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppColors.shadowColor,
                                  offset: Offset(0, 4),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                AppAssets.icMicOrange,
                                width: 18,
                                height: 25,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 36),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Soft decorative blue orb background shared by Chatbot screens 20-23.
class ChatbotGlowBackground extends StatelessWidget {
  const ChatbotGlowBackground({
    super.key,
    required this.topOffset,
    this.showWatermarkRobot = false,
  });

  final double topOffset;
  final bool showWatermarkRobot;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            left: -70,
            top: topOffset + 10,
            child: _GlowBlob(
              width: 190,
              height: 220,
              color: const Color(0xFFB7DBFB).withValues(alpha: 0.45),
            ),
          ),
          Positioned(
            right: -70,
            top: topOffset + 10,
            child: _GlowBlob(
              width: 190,
              height: 220,
              color: const Color(0xFFB7DBFB).withValues(alpha: 0.45),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: topOffset,
            child: Center(
              child: _GlowBlob(
                width: 261,
                height: 261,
                color: const Color(0xFF84A0FF).withValues(alpha: 0.35),
              ),
            ),
          ),
          if (showWatermarkRobot)
            Positioned(
              left: 0,
              right: 0,
              top: topOffset + 120,
              child: const Center(
                child: Opacity(
                  opacity: 0.45,
                  child: SukiRobotArtwork(width: 195, height: 240),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 28, sigmaY: 28),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

/// Properly framed Suki robot artwork (crops transparent margins cleanly).
class SukiRobotArtwork extends StatelessWidget {
  const SukiRobotArtwork({
    super.key,
    required this.width,
    required this.height,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRect(
        child: OverflowBox(
          maxWidth: width * 2.15,
          maxHeight: height * 1.45,
          alignment: const Alignment(0, -0.05),
          child: Image.asset(
            AppAssets.homeRobot,
            width: width * 2.15,
            height: height * 1.45,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
