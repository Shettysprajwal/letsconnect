import 'package:equatable/equatable.dart';

class Chat extends Equatable {
  final String id;
  final String name;
  final String? profileImageUrl;
  final List<String> participantIds;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final bool isGroup;
  final int unreadCount;
  final bool isPinned;

  const Chat({
    required this.id,
    required this.name,
    this.profileImageUrl,
    required this.participantIds,
    this.lastMessage,
    this.lastMessageTime,
    this.isGroup = false,
    this.unreadCount = 0,
    this.isPinned = false,
  });

  Chat copyWith({
    String? id,
    String? name,
    String? profileImageUrl,
    List<String>? participantIds,
    String? lastMessage,
    DateTime? lastMessageTime,
    bool? isGroup,
    int? unreadCount,
    bool? isPinned,
  }) {
    return Chat(
      id: id ?? this.id,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      participantIds: participantIds ?? this.participantIds,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      isGroup: isGroup ?? this.isGroup,
      unreadCount: unreadCount ?? this.unreadCount,
      isPinned: isPinned ?? this.isPinned,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'profileImageUrl': profileImageUrl,
      'participantIds': participantIds,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime?.millisecondsSinceEpoch,
      'isGroup': isGroup,
      'unreadCount': unreadCount,
      'isPinned': isPinned,
    };
  }

  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(
      id: json['id'] as String,
      name: json['name'] as String,
      profileImageUrl: json['profileImageUrl'] as String?,
      participantIds: List<String>.from(json['participantIds'] as List),
      lastMessage: json['lastMessage'] as String?,
      lastMessageTime: json['lastMessageTime'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['lastMessageTime'] as int)
          : null,
      isGroup: json['isGroup'] as bool? ?? false,
      unreadCount: json['unreadCount'] as int? ?? 0,
      isPinned: json['isPinned'] as bool? ?? false,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        profileImageUrl,
        participantIds,
        lastMessage,
        lastMessageTime,
        isGroup,
        unreadCount,
        isPinned,
      ];
}
