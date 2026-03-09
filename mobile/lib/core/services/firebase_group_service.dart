import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/models/group_model.dart';
import '../../utils/logger.dart';

class FirebaseGroupService {
  final _firestore = FirebaseFirestore.instance;

  Future<void> createGroup({
    required String groupId,
    required String name,
    required String adminId,
    required List<String> memberIds,
    String? description,
    String? profileImageUrl,
  }) async {
    try {
      final group = Group(
        id: groupId,
        name: name,
        description: description,
        profileImageUrl: profileImageUrl,
        memberIds: memberIds,
        adminId: adminId,
        createdAt: DateTime.now(),
      );

      await _firestore.collection('groups').doc(groupId).set(group.toJson());
      AppLogger.log('Group created: $groupId');
    } catch (e) {
      AppLogger.error('Error creating group: $e');
      rethrow;
    }
  }

  Future<Group?> getGroup(String groupId) async {
    try {
      final doc = await _firestore.collection('groups').doc(groupId).get();
      if (doc.exists) {
        return Group.fromJson(doc.data()!);
      }
      return null;
    } catch (e) {
      AppLogger.error('Error getting group: $e');
      rethrow;
    }
  }

  Stream<QuerySnapshot> getUserGroupsStream(String userId) {
    return _firestore
        .collection('groups')
        .where('memberIds', arrayContains: userId)
        .snapshots();
  }

  Future<void> addMemberToGroup(String groupId, String memberId) async {
    try {
      await _firestore.collection('groups').doc(groupId).update({
        'memberIds': FieldValue.arrayUnion([memberId]),
      });
      AppLogger.log('Member added to group: $groupId');
    } catch (e) {
      AppLogger.error('Error adding member to group: $e');
      rethrow;
    }
  }

  Future<void> removeMemberFromGroup(String groupId, String memberId) async {
    try {
      await _firestore.collection('groups').doc(groupId).update({
        'memberIds': FieldValue.arrayRemove([memberId]),
      });
      AppLogger.log('Member removed from group: $groupId');
    } catch (e) {
      AppLogger.error('Error removing member from group: $e');
      rethrow;
    }
  }

  Future<void> updateGroupInfo({
    required String groupId,
    String? name,
    String? description,
    String? profileImageUrl,
  }) async {
    try {
      final data = <String, dynamic>{};
      if (name != null) data['name'] = name;
      if (description != null) data['description'] = description;
      if (profileImageUrl != null) data['profileImageUrl'] = profileImageUrl;

      if (data.isNotEmpty) {
        await _firestore.collection('groups').doc(groupId).update(data);
        AppLogger.log('Group updated: $groupId');
      }
    } catch (e) {
      AppLogger.error('Error updating group: $e');
      rethrow;
    }
  }

  Future<void> deleteGroup(String groupId) async {
    try {
      await _firestore.collection('groups').doc(groupId).delete();
      AppLogger.log('Group deleted: $groupId');
    } catch (e) {
      AppLogger.error('Error deleting group: $e');
      rethrow;
    }
  }
}
