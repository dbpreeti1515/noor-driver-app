class ChatModel {
  final String? id;
  final String? name;
  final String? lastMessage;
  final String? time;
  final String? imageUrl;
  final int? unreadCount;

  ChatModel({
    this.id,
    this.name,
    this.lastMessage,
    this.time,
    this.imageUrl,
    this.unreadCount,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    // Handling potential nested structure for the user
    final user = json['user'] ?? json['participant'] ?? {};

    return ChatModel(
      id: json['_id']?.toString() ?? json['id']?.toString(),
      name:
          user['name']?.toString() ??
          user['fullName']?.toString() ??
          json['name']?.toString() ??
          'Unknown',
      lastMessage:
          json['lastMessage']?.toString() ??
          json['latestMessage']?.toString() ??
          '',
      time: json['updatedAt']?.toString() ?? json['time']?.toString() ?? '',
      imageUrl:
          user['image']?.toString() ??
          user['profileImage']?.toString() ??
          json['imageUrl']?.toString() ??
          'https://randomuser.me/api/portraits/men/31.jpg',
      unreadCount: json['unreadCount'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'lastMessage': lastMessage,
      'time': time,
      'imageUrl': imageUrl,
      'unreadCount': unreadCount,
    };
  }
}
