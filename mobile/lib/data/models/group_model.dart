import 'package:equatable/equatable.dart';

class Group extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String? profileImageUrl;
  final List<String> memberIds;
  final String adminId;
  final DateTime createdAt;

  const Group({
    required this.id,
    required this.name,
    this.description,
    this.profileImageUrl,
    required this.memberIds,
    required this.adminId,
    required this.createdAt,
  });

  Group copyWith({
    String? id,
    String? name,
    String? description,
    String? profileImageUrl,
    List<String>? memberIds,
    String? adminId,
    DateTime? createdAt,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      memberIds: memberIds ?? this.memberIds,
      adminId: adminId ?? this.adminId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'profileImageUrl': profileImageUrl,
      'memberIds': memberIds,
      'adminId': adminId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
      memberIds: List<String>.from(json['memberIds'] as List),
      adminId: json['adminId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        profileImageUrl,
        memberIds,
        adminId,
        createdAt,
      ];
}
