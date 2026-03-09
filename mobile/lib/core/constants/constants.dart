class Constants {
  // App Info
  static const String appName = 'LetsConnect';
  static const String appVersion = '1.0.0';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String chatsCollection = 'chats';
  static const String messagesCollection = 'messages';
  static const String groupsCollection = 'groups';
  static const String scheduledMessagesCollection = 'scheduled_messages';
  static const String statusCollection = 'status';

  // Shared Preferences Keys
  static const String userIdKey = 'user_id';
  static const String phoneNumberKey = 'phone_number';
  static const String userNameKey = 'user_name';
  static const String isLoggedInKey = 'is_logged_in';
  static const String darkModeKey = 'dark_mode';

  // Message Types
  static const int messageTypeText = 0;
  static const int messageTypeImage = 1;
  static const int messageTypeVideo = 2;
  static const int messageTypeAudio = 3;
  static const int messageTypeDocument = 4;
  static const int messageTypeLocation = 5;
  static const int messageTypeCall = 6;

  // Call Types
  static const int callTypeVoice = 1;
  static const int callTypeVideo = 2;

  // Status Types
  static const int statusTypeText = 0;
  static const int statusTypeImage = 1;
  static const int statusTypeVideo = 2;

  // Durations
  static const Duration otpCodeExpiry = Duration(minutes: 10);
  static const Duration messageDeliveryTimeout = Duration(seconds: 30);
  static const Duration userPresenceTimeout = Duration(minutes: 5);

  // API Endpoints
  static const String apiBaseUrl = 'https://api.letsconnect.app/v1';

  // Permissions
  static const List<String> cameraPermissions = ['camera', 'microphone'];
  static const List<String> mediaPermissions = ['photos', 'videos'];
  static const List<String> contactPermissions = ['contacts'];
}
