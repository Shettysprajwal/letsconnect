import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String uid;
  final String phoneNumber;
  final String? displayName;
  final String? profileImageUrl;
  final String? statusMessage;
  final DateTime createdAt;
  final DateTime? lastSeen;
  final bool isOnline;

  const User({
    required this.uid,
    required this.phoneNumber,
    this.displayName,
    this.profileImageUrl,
    this.statusMessage,
    required this.createdAt,
    this.lastSeen,
    this.isOnline = false,
  });

  User copyWith({
    String? uid,
    String? phoneNumber,
    String? displayName,
    String? profileImageUrl,
    String? statusMessage,
    DateTime? createdAt,
    DateTime? lastSeen,
    bool? isOnline,
  }) {
    return User(
      uid: uid ?? this.uid,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      displayName: displayName ?? this.displayName,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      statusMessage: statusMessage ?? this.statusMessage,
      createdAt: createdAt ?? this.createdAt,
      lastSeen: lastSeen ?? this.lastSeen,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'phoneNumber': phoneNumber,
      'displayName': displayName,
      'profileImageUrl': profileImageUrl,
      'statusMessage': statusMessage,
      'createdAt': createdAt.toIso8601String(),
      'lastSeen': lastSeen?.toIso8601String(),
      'isOnline': isOnline,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'] as String,
      phoneNumber: json['phoneNumber'] as String,
      displayName: json['displayName'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
      statusMessage: json['statusMessage'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastSeen: json['lastSeen'] != null
          ? DateTime.parse(json['lastSeen'] as String)
          : null,
      isOnline: json['isOnline'] as bool? ?? false,
    );
  }

  @override
  List<Object?> get props => [
        uid,
        phoneNumber,
        displayName,
        profileImageUrl,
        statusMessage,
        createdAt,
        lastSeen,
        isOnline,
      ];
}
