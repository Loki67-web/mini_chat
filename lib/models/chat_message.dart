class ChatMessage {
  ChatMessage({
    required this.sender,
    required this.englishText,
    required this.teluguText,
    required this.timestamp,
    this.isTranslated = false,
  });

  final String sender;
  final String englishText;
  final String teluguText;
  final String timestamp;
  bool isTranslated;
}
