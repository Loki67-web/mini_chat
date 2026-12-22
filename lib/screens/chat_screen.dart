import 'package:flutter/material.dart';

import '../models/chat_message.dart';
import '../services/translation_service.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input_bar.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  final TranslationService _translationService = TranslationService();
  bool isDarkMode = false;

  final List<ChatMessage> _messages = [
    ChatMessage(
      sender: 'Ravi',
      englishText: 'Hi! How are you doing today?',
      teluguText: 'హాయ్! ఈ రోజు ఎలా ఉన్నావు?',
      timestamp: '10:02 AM',
    ),
    ChatMessage(
      sender: 'Me',
      englishText: 'I’m doing well, thanks. How about you?',
      teluguText: 'నేను బాగున్నాను, ధన్యవాదాలు. మరి నువ్వు?',
      timestamp: '10:03 AM',
    ),
    ChatMessage(
      sender: 'Ravi',
      englishText: 'Great! Are you free for coffee this afternoon?',
      teluguText: 'బాగుంది! ఈ మధ్యాహ్నం కాఫీకి ఖాళీగా ఉన్నావా?',
      timestamp: '10:04 AM',
    ),
    ChatMessage(
      sender: 'Me',
      englishText: 'Yes, that sounds lovely. What time?',
      teluguText: 'అవును, బాగుంటుంది. ఏ సమయంలో?',
      timestamp: '10:05 AM',
    ),
    ChatMessage(
      sender: 'Ravi',
      englishText: 'How about 3 o’clock at our usual place?',
      teluguText: 'మనకు ఎప్పుడూ వెళ్లే చోట మధ్యాహ్నం 3 గంటలకు ఎలా ఉంటుంది?',
      timestamp: '10:06 AM',
    ),
  ];

  String _formatTimestamp(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  void _sendMessage(String text) {
    final now = DateTime.now();
    setState(() {
      _messages.add(
        ChatMessage(
          sender: 'Me',
          englishText: text,
          teluguText: '(Translation unavailable)',
          timestamp: _formatTimestamp(now),
        ),
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _toggleTranslation(ChatMessage message) async {
    if (message.isTranslating) return;

    if (message.isTranslated || message.hasLiveTranslation) {
      setState(() {
        message.isTranslated = !message.isTranslated;
        message.translationError = null;
      });
      return;
    }

    setState(() {
      message.isTranslating = true;
      message.translationError = null;
    });

    try {
      final translation = await _translationService.translateEnglishToTelugu(
        message.englishText,
      );
      if (!mounted) return;
      setState(() {
        message.teluguText = translation;
        message.hasLiveTranslation = true;
        message.isTranslated = true;
        message.isTranslating = false;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        message.isTranslating = false;
        message.translationError = error is TranslationException
            ? error.message
            : 'Translation failed. Check your connection and try again.';
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _translationService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF6750A4);
    final lightColorScheme = ColorScheme.fromSeed(seedColor: seedColor);
    final darkColorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );
    final colorScheme = isDarkMode ? darkColorScheme : lightColorScheme;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: lightColorScheme,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: darkColorScheme,
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          titleSpacing: 18,
          title: Row(
            children: [
              CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                child: Icon(
                  Icons.forum_rounded,
                  color: colorScheme.onPrimaryContainer,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mini Chat'),
                  Text(
                    'Ravi',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () => setState(() => isDarkMode = !isDarkMode),
              tooltip: isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
              icon: Icon(
                isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return MessageBubble(
                    message: message,
                    onToggleTranslate: () => _toggleTranslation(message),
                  );
                },
              ),
            ),
            const Divider(height: 1),
            MessageInputBar(onSend: _sendMessage),
          ],
        ),
      ),
    );
  }
}
