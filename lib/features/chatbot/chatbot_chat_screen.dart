import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import 'chatbot_audio_screen.dart';
import 'chatbot_welcome_screen.dart';

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.isUser,
    this.hasDetailAction = false,
  });

  final String text;
  final bool isUser;
  final bool hasDetailAction;
}

/// Implements Figma `21-chatbot Text` (node 408:1114) and
/// `22-chatbot Text1` (node 503:1277).
class ChatbotChatScreen extends StatefulWidget {
  const ChatbotChatScreen({
    super.key,
    required this.authState,
    this.initialUserPrompt,
  });

  final AppAuthState authState;
  final String? initialUserPrompt;

  @override
  State<ChatbotChatScreen> createState() => _ChatbotChatScreenState();
}

class _ChatbotChatScreenState extends State<ChatbotChatScreen> {
  static const Color _userOrange = Color(0xFFE45835);

  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final List<_ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    final name = widget.authState.isLoggedIn ? widget.authState.username : 'Zee';
    _messages = [
      _ChatMessage(
        text:
            'Hallo $name, aku Suki asisten anda untuk memantau banjir dan kerumunan',
        isUser: false,
      ),
      const _ChatMessage(
        text: 'Ingin tahu kondisi di area tertentu?',
        isUser: false,
      ),
      const _ChatMessage(
        text: 'Update kondisi di jalan XXXXXX',
        isUser: true,
      ),
      const _ChatMessage(
        text:
            'Kondisi jalan di xxxxx saat ini lancar dengan sedikit hambatan di beberapa titik. Perkiraan waktu tempuh: 30 menit.',
        isUser: false,
        hasDetailAction: true,
      ),
    ];

    if (widget.initialUserPrompt != null &&
        widget.initialUserPrompt!.trim().isNotEmpty) {
      _appendUserAndReply(widget.initialUserPrompt!.trim());
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _appendUserAndReply(String userText) {
    _messages.add(_ChatMessage(text: userText, isUser: true));
    final lower = userText.toLowerCase();
    String reply;
    if (lower.contains('banjir')) {
      reply =
          'Terdeteksi curah hujan sedang di sekitar area tersebut. Tinggi muka air masih status Siaga 3 (aman dilalui kendaraan).';
    } else if (lower.contains('kerumunan') || lower.contains('demo')) {
      reply =
          'Terdapat kepadatan massa di sekitar Monumen Nasional. Disarankan menggunakan jalur alternatif.';
    } else {
      reply =
          'Kondisi area yang Anda tanyakan saat ini terpantau lancar dengan kepadatan normal. Perkiraan waktu tempuh: 20 menit.';
    }
    _messages.add(
      _ChatMessage(text: reply, isUser: false, hasDetailAction: true),
    );
  }

  void _handleSend() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _appendUserAndReply(text);
      _messageController.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _openAudioMode() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ChatbotAudioScreen(authState: widget.authState),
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
          // Watermark blue orbs & Suki robot behind messages (node 503:1278)
          const ChatbotGlowBackground(
            topOffset: 260,
            showWatermarkRobot: true,
          ),

          SafeArea(
            child: Column(
              children: [
                // Top-left close button (node 503:1288)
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

                // Chat message list
                Expanded(
                  child: ListView.separated(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(26, 12, 26, 20),
                    itemCount: _messages.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 18),
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      return Align(
                        alignment: msg.isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 262),
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                          decoration: BoxDecoration(
                            color: msg.isUser
                                ? _userOrange
                                : AppColors.primaryNavy,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                msg.text,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textWhite,
                                  height: 1.38,
                                ),
                              ),
                              if (msg.hasDetailAction) ...[
                                const SizedBox(height: 8),
                                Center(
                                  child: GestureDetector(
                                    onTap: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Menampilkan detail kondisi lalu lintas & lokasi',
                                          ),
                                          duration: Duration(seconds: 1),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      'Detail',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFFA0CFEE),
                                        decoration: TextDecoration.underline,
                                        decorationColor: Color(0xFFA0CFEE),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Bottom input bar + mic button (nodes 503:1295 & 503:1299)
                ChatbotInputBar(
                  controller: _messageController,
                  onSend: _handleSend,
                  onMicTap: _openAudioMode,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Shared bottom message composer bar used by Chatbot text & audio screens.
class ChatbotInputBar extends StatelessWidget {
  const ChatbotInputBar({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onMicTap,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onMicTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 8, 22, 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.splashSecondaryBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.black.withValues(alpha: 0.08),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onSubmitted: (_) => onSend(),
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textBlack,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 11,
                        ),
                        hintText: 'Type your message....',
                        hintStyle: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF7B8596),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    key: const Key('chatbot_send_button'),
                    onPressed: onSend,
                    icon: SvgPicture.asset(
                      AppAssets.icSendPaperplane,
                      width: 17,
                      height: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            key: const Key('chatbot_mic_toggle'),
            onTap: onMicTap,
            child: Container(
              width: 36,
              height: 36,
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
                    offset: Offset(0, 2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppAssets.icMicOrange,
                  width: 12,
                  height: 17,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
