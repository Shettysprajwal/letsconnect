import 'package:firebase_messaging/firebase_messaging.dart';
import '../utils/logger.dart';

class PushNotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initialize() async {
    try {
      // Request user permission
      await _firebaseMessaging.requestPermission(
        alert: true,
        announcement: true,
        badge: true,
        carefullyProvisioned: true,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      // Get FCM token
      final token = await _firebaseMessaging.getToken();
      AppLogger.log('FCM Token: $token');

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        AppLogger.log('Message received: ${message.notification?.title}');
        _handleMessage(message);
      });

      // Handle background messages
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        AppLogger.log('Message opened: ${message.notification?.title}');
        _handleMessage(message);
      });
    } catch (e) {
      AppLogger.error('Error initializing FCM: $e');
    }
  }

  Future<String?> getToken() async {
    try {
      return await _firebaseMessaging.getToken();
    } catch (e) {
      AppLogger.error('Error getting FCM token: $e');
      return null;
    }
  }

  void _handleMessage(RemoteMessage message) {
    // Handle notification based on data
    if (message.data['type'] == 'message') {
      AppLogger.log('New message from: ${message.data['sender']}');
    } else if (message.data['type'] == 'call') {
      AppLogger.log('Incoming call from: ${message.data['caller']}');
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
      AppLogger.log('Subscribed to topic: $topic');
    } catch (e) {
      AppLogger.error('Error subscribing to topic: $e');
    }
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
      AppLogger.log('Unsubscribed from topic: $topic');
    } catch (e) {
      AppLogger.error('Error unsubscribing from topic: $e');
    }
  }
}
