class ChatMessage {
  final String? id;
  final String? message;
  final bool isSender;
  final DateTime? timestamp;
  final String? senderId;

  ChatMessage({
    this.id,
    this.message,
    this.isSender = false,
    this.timestamp,
    this.senderId,
  });

  factory ChatMessage.fromJson(
    Map<String, dynamic> json,
    String currentUserId,
  ) {
    final senderId =
        json['senderId']?.toString() ?? json['fromUserId']?.toString();
    return ChatMessage(
      id: json['_id']?.toString() ?? json['id']?.toString(),
      message: json['message']?.toString() ?? '',
      isSender: senderId == currentUserId,
      timestamp:
          json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'].toString())
              : json['timestamp'] != null
              ? DateTime.tryParse(json['timestamp'].toString())
              : DateTime.now(),
      senderId: senderId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'senderId': senderId,
      'createdAt': timestamp?.toIso8601String(),
    };
  }
}
