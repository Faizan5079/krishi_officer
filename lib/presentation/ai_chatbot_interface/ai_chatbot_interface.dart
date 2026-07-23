import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/chat_message_widget.dart';
import './widgets/text_input_widget.dart';
import './widgets/typing_indicator_widget.dart';
import './widgets/voice_input_widget.dart';

class AiChatbotInterface extends StatefulWidget {
  const AiChatbotInterface({Key? key}) : super(key: key);

  @override
  State<AiChatbotInterface> createState() =>
      _AiChatbotInterfaceState();
}

class _AiChatbotInterfaceState extends State<AiChatbotInterface> {
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> _messages = [];

  bool _isVoiceMode = false;
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();

    _messages.add({
      'id': 1,
      'content':
      'Hello! I am your Digital Krishi Officer. Ask me about crops, mandi prices, weather or government schemes.',
      'isUser': false,
      'timestamp': DateTime.now(),
    });
  }

  void _handleSendMessage(String message) {
    if (message.trim().isEmpty) return;

    setState(() {
      _messages.add({
        'id': _messages.length + 1,
        'content': message,
        'isUser': true,
        'timestamp': DateTime.now(),
      });
      _isTyping = true;
    });

    _scrollToBottom();

    Future.delayed(const Duration(seconds: 2), () {
      _generateDemoResponse(message);
    });
  }

  void _generateDemoResponse(String userMessage) {
    final msg = userMessage.toLowerCase();
    String response;

    if (msg.contains('price') || msg.contains('mandi')) {
      response =
      '🌾 Bajra: ₹2,250/qtl\n🌿 Mustard: ₹5,800/qtl\n🌱 Moong: ₹6,900/qtl\n\nMustard prices increased this week.';
    } else if (msg.contains('disease') || msg.contains('leaf')) {
      response =
      'Yellow spots may indicate Leaf Blight.\nSpray Mancozeb 2g/L every 10 days.\nEnsure proper drainage.';
    } else if (msg.contains('weather')) {
      response =
      '🌧 Today: Moderate rain\n☀ Tomorrow: Sunny\nHeavy rain expected Thursday.';
    } else if (msg.contains('scheme')) {
      response =
      'Available schemes:\n• PM Kisan\n• Soil Health Card\n• Crop Insurance\n• Solar Pump Subsidy';
    } else {
      response =
      'You can ask about:\n• Crop diseases\n• Market prices\n• Weather alerts\n• Government schemes';
    }

    setState(() {
      _messages.add({
        'id': _messages.length + 1,
        'content': response,
        'isUser': false,
        'timestamp': DateTime.now(),
      });
      _isTyping = false;
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _toggleVoiceMode() {
    setState(() {
      _isVoiceMode = !_isVoiceMode;
    });
  }

  void _handleVoiceInput(String voiceText) {
    _handleSendMessage(voiceText);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("AI Krishi Assistant"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.fromLTRB(0, 2.h, 0, 12.h),
              itemCount:
              _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isTyping) {
                  return const TypingIndicatorWidget(
                      isVisible: true);
                }

                final message = _messages[index];

                return ChatMessageWidget(
                  message: message,
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: _isVoiceMode
                ? VoiceInputWidget(
              onVoiceInput:
              _handleVoiceInput,
            )
                : TextInputWidget(
              onSendMessage:
              _handleSendMessage,
              onVoiceToggle:
              _toggleVoiceMode,
              isVoiceMode:
              _isVoiceMode,
            ),
          ),
        ],
      ),
    );
  }
}