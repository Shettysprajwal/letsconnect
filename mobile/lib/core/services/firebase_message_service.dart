import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../utils/encryption_utils.dart';
import '../../utils/logger.dart';
import '../../constants/constants.dart';

class FirebaseMessageService {
  final _firestore = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;

  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    required String senderName,
    required String content,
    required int type,
    String? mediaUrl,
    String? mediaType,
    int? scheduledFor,
  }) async {
    try {
      final encryptedContent = EncryptionUtils.encrypt(content);
      final messageId = _firestore.collection('messages').doc().id;

      final messageData = {
        'id': messageId,
        'chatId': chatId,
        'senderId': senderId,
        'senderName': senderName,
        'content': encryptedContent,
        'type': type,
        'timestamp': FieldValue.serverTimestamp(),
        'isRead': false,
        'isDelivered': true,
        'mediaUrl': mediaUrl,
        'mediaType': mediaType,
        'scheduledFor': scheduledFor,
      };

      if (scheduledFor == null) {
        await _firestore.collection('messages').doc(messageId).set(messageData);
        await _updateChatLastMessage(chatId, content);
      } else {
        // For scheduled messages, store in a separate collection
        await _firestore
            .collection('scheduled_messages')
            .doc(messageId)
            .set(messageData);
      }

      AppLogger.log('Message sent successfully: $messageId');
    } catch (e) {
      AppLogger.error('Error sending message: $e');
      rethrow;
    }
  }

  Stream<QuerySnapshot> getMessagesStream(String chatId) {
    return _firestore
        .collection('messages')
        .where('chatId', isEqualTo: chatId)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future<void> markMessageAsRead(String messageId) async {
    try {
      await _firestore.collection('messages').doc(messageId).update({
        'isRead': true,
      });
    } catch (e) {
      AppLogger.error('Error marking message as read: $e');
      rethrow;
    }
  }

  Future<void> deleteMessage(String messageId) async {
    try {
      await _firestore.collection('messages').doc(messageId).delete();
    } catch (e) {
      AppLogger.error('Error deleting message: $e');
      rethrow;
    }
  }

  Future<void> editMessage(String messageId, String newContent) async {
    try {
      final encryptedContent = EncryptionUtils.encrypt(newContent);
      await _firestore.collection('messages').doc(messageId).update({
        'content': encryptedContent,
        'isEdited': true,
        'editedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      AppLogger.error('Error editing message: $e');
      rethrow;
    }
  }

  Future<String?> uploadMedia(String filePath, String mediaType) async {
    try {
      final fileName = DateTime.now().millisecondsSinceEpoch.toString();
      final ref = _storage.ref().child('media/$mediaType/$fileName');
      final uploadTask = ref.putFile(
        await Future.value(filePath),
      );
      final snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      AppLogger.error('Error uploading media: $e');
      rethrow;
    }
  }

  Future<void> _updateChatLastMessage(String chatId, String lastMessage) async {
    try {
      await _firestore.collection('chats').doc(chatId).update({
        'lastMessage': lastMessage,
        'lastMessageTime': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      AppLogger.error('Error updating chat last message: $e');
    }
  }

  Future<void> scheduleMessage({
    required String chatId,
    required String senderId,
    required String senderName,
    required String content,
    required DateTime scheduledTime,
  }) async {
    try {
      final messageId = _firestore.collection('scheduled_messages').doc().id;
      await _firestore.collection('scheduled_messages').doc(messageId).set({
        'id': messageId,
        'chatId': chatId,
        'senderId': senderId,
        'senderName': senderName,
        'content': EncryptionUtils.encrypt(content),
        'type': 0, // text type
        'scheduledFor': scheduledTime.millisecondsSinceEpoch,
        'isSent': false,
        'createdAt': FieldValue.serverTimestamp(),
      });

      AppLogger.log('Message scheduled: $messageId');
    } catch (e) {
      AppLogger.error('Error scheduling message: $e');
      rethrow;
    }
  }
}
