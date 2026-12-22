class ChatMessage {
  ChatMessage({
    required this.sender,
    required this.englishText,
    required this.teluguText,
    required this.timestamp,
    this.isTranslated = false,
    this.hasLiveTranslation = false,
  });

  final String sender;
  final String englishText;
  String teluguText;
  final String timestamp;
  bool isTranslated;
  bool isTranslating = false;
  bool hasLiveTranslation;
  String? translationError;
}
