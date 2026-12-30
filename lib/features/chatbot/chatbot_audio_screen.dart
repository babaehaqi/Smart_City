import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import 'chatbot_chat_screen.dart';
import 'chatbot_welcome_screen.dart';

/// Implements Figma `23-chatbot audio` (node 518:1450).
class ChatbotAudioScreen extends StatefulWidget {
  const ChatbotAudioScreen({
    super.key,
    required this.authState,
  });

  final AppAuthState authState;

  @override
  State<ChatbotAudioScreen> createState() => _ChatbotAudioScreenState();
}

class _ChatbotAudioScreenState extends State<ChatbotAudioScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  late final AnimationController _pulseController;
  bool _isListening = true;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
      lowerBound: 0.92,
      upperBound: 1.08,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _toggleListening() {
    setState(() {
      _isListening = !_isListening;
      if (_isListening) {
        _pulseController.repeat(reverse: true);
      } else {
        _pulseController.stop();
      }
    });
  }

  void _sendToTextChat([String? voiceTranscript]) {
    final text = (voiceTranscript ?? _messageController.text).trim();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ChatbotChatScreen(
          authState: widget.authState,
          initialUserPrompt: text.isEmpty ? null : text,
        ),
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
          // Soft blue orbs & watermark Suki robot (node 518:1451)
          const ChatbotGlowBackground(
            topOffset: 260,
            showWatermarkRobot: true,
          ),

          SafeArea(
            child: Column(
              children: [
                // Top-left close button (node 518:1461)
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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Status text: Mendengarkan (node 565:1611)
                      Text(
                        _isListening ? 'Mendengarkan' : 'Ketuk untuk bicara',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textHeading,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Mirrored sound waveform + central 120x120 mic circle
                      // (nodes 565:1637 & 414:1118)
                      SizedBox(
                        height: 132,
                        width: double.infinity,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Left & right pulsing waveforms
                            ScaleTransition(
                              scale: _pulseController,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Transform.flip(
                                      flipX: true,
                                      child: Image.asset(
                                        AppAssets.chatbotWaveform,
                                        height: 78,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Image.asset(
                                      AppAssets.chatbotWaveform,
                                      height: 78,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Central 120x120 mic button
                            GestureDetector(
                              key: const Key('chatbot_audio_center_mic'),
                              onTap: _toggleListening,
                              child: Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: AppColors.splashSecondaryBg,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFD5D5D5),
                                    width: 1.5,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x26000000),
                                      offset: Offset(0, 4),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    AppAssets.icMicOrange,
                                    width: 34,
                                    height: 46,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Bottom input bar (nodes 518:1468 & 518:1472)
                ChatbotInputBar(
                  controller: _messageController,
                  onSend: _sendToTextChat,
                  onMicTap: () => _sendToTextChat(
                    'Bagaimana kondisi banjir hari ini?',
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
