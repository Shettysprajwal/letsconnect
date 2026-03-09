import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/models/chat_model.dart';
import '../../utils/logger.dart';

class FirebaseChatService {
  final _firestore = FirebaseFirestore.instance;

  Future<void> createChat({
    required String chatId,
    required String name,
    required List<String> participantIds,
    bool isGroup = false,
  }) async {
    try {
      final chatData = Chat(
        id: chatId,
        name: name,
        participantIds: participantIds,
        isGroup: isGroup,
      );

      await _firestore.collection('chats').doc(chatId).set(chatData.toJson());
      AppLogger.log('Chat created: $chatId');
    } catch (e) {
      AppLogger.error('Error creating chat: $e');
      rethrow;
    }
  }

  Stream<QuerySnapshot> getChatsStream(String userId) {
    return _firestore
        .collection('chats')
        .where('participantIds', arrayContains: userId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots();
  }

  Future<Chat?> getChat(String chatId) async {
    try {
      final doc = await _firestore.collection('chats').doc(chatId).get();
      if (doc.exists) {
        return Chat.fromJson(doc.data()!);
      }
      return null;
    } catch (e) {
      AppLogger.error('Error getting chat: $e');
      rethrow;
    }
  }

  Future<void> updateChatUnreadCount(
    String chatId,
    String userId,
    int count,
  ) async {
    try {
      await _firestore.collection('chats').doc(chatId).update({
        'unreadCount': count,
      });
    } catch (e) {
      AppLogger.error('Error updating unread count: $e');
    }
  }

  Future<void> pinChat(String chatId) async {
    try {
      await _firestore.collection('chats').doc(chatId).update({
        'isPinned': true,
      });
    } catch (e) {
      AppLogger.error('Error pinning chat: $e');
      rethrow;
    }
  }

  Future<void> unpinChat(String chatId) async {
    try {
      await _firestore.collection('chats').doc(chatId).update({
        'isPinned': false,
      });
    } catch (e) {
      AppLogger.error('Error unpinning chat: $e');
      rethrow;
    }
  }

  Future<void> deleteChat(String chatId) async {
    try {
      await _firestore.collection('chats').doc(chatId).delete();
      AppLogger.log('Chat deleted: $chatId');
    } catch (e) {
      AppLogger.error('Error deleting chat: $e');
      rethrow;
    }
  }
}
