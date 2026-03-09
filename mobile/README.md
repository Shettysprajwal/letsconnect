# LetsConnect - Flutter Messaging App

A production-ready cross-platform messaging application built with Flutter and Firebase, featuring real-time messaging, voice/video calls, and more.

## 📱 Features

### Core Features
- ✅ Phone number authentication with OTP
- ✅ One-to-one messaging
- ✅ Group chats with admin controls
- ✅ Real-time message delivery and read receipts
- ✅ Media sharing (images, videos, documents)
- ✅ Voice and video calling with WebRTC
- ✅ User presence/online status
- ✅ Typing indicators

### Advanced Features
- 🔄 Scheduled messaging
- 😊 Message reactions
- ✏️ Message editing and deletion
- 👥 Group management (add/remove members)
- 🌐 Status/Stories (24-hour disappearing messages)
- 📌 Pin important chats
- 🔍 Advanced message search
- 🔔 Push notifications via Firebase Cloud Messaging
- 🔐 End-to-end encryption support
- 🌓 Dark mode and light mode

## 🏗️ Architecture

The application follows **Clean Architecture** principles with feature-based organization:

```
lib/
├── config/                 # App configuration
│   ├── app_theme.dart     # Material 3 theming
│   └── firebase_config.dart
├── core/
│   ├── constants/         # App constants
│   ├── services/          # Firebase services
│   │   ├── firebase_auth_service.dart
│   │   ├── firebase_chat_service.dart
│   │   ├── firebase_group_service.dart
│   │   ├── firebase_message_service.dart
│   │   ├── notification_service.dart
│   │   └── webrtc_call_service.dart
│   └── utils/
│       ├── encryption_utils.dart
│       └── logger.dart
├── data/
│   └── models/            # Data models
│       ├── user_model.dart
│       ├── chat_model.dart
│       ├── message_model.dart
│       └── group_model.dart
└── presentation/
    ├── providers/         # State management with Provider
    │   └── auth_provider.dart
    └── screens/           # UI Screens
        ├── splash_screen.dart
        ├── phone_login_screen.dart
        ├── otp_verification_screen.dart
        ├── profile_setup_screen.dart
        └── home_screen.dart
```

## 🛠️ Technology Stack

### Frontend
- **Flutter** (3.22.2+) - Cross-platform mobile framework
- **Dart** (3.4.3+) - Programming language
- **Provider** - State management
- **Material 3** - Modern UI design

### Backend & Services
- **Firebase Authentication** - Phone OTP authentication
- **Cloud Firestore** - Real-time database
- **Firebase Storage** - Media storage
- **Firebase Cloud Messaging** - Push notifications
- **Firebase Functions** - Serverless backend

### Communication
- **Flutter WebRTC** - Voice and video calls
- **Firebase Realtime Updates** - Real-time messaging

### Security
- **Encrypt** - Message encryption
- **Firebase Security Rules** - Database access control

### Additional Libraries
- **http/Dio** - Network requests
- **Shared Preferences** - Local storage
- **Hive** - Encrypted local database
- **GetIt** - Service locator
- **UUID** - Unique identifiers
- **Timeago** - Relative time display

## 📋 Prerequisites

- Flutter SDK (3.22.2+)
- Dart SDK (3.4.3+)
- Android Studio (for Android development)
- Xcode (for iOS development)
- Google Firebase Account

## 🚀 Getting Started

### 1. Clone the Repository
```bash
git clone https://github.com/yourname/letsconnect.git
cd letsconnect/mobile
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Configure Firebase
See [FIREBASE_SETUP.md](FIREBASE_SETUP.md) for detailed Firebase configuration instructions.

### 4. Run the App

#### Android
```bash
flutter run
```

#### iOS
```bash
flutter run -t ios
```

## 📝 Project Structure Explained

### Config Layer
- Handles app initialization
- Theme configuration
- Firebase setup

### Core Layer
- Business logic services
- Firebase service wrappers
- Utilities and constants
- Encryption logic

### Data Layer
- Data models
- Serialization/Deserialization
- Repository implementations (can be extended)

### Presentation Layer
- UI Screens
- State management providers
- Widgets

## 🔐 Security Features

1. **Phone OTP Authentication** - Secure phone-based login
2. **End-to-End Encryption** - Message encryption in transit
3. **Firebase Security Rules** - Database-level access control
4. **Secure Storage** - Encrypted local data storage
5. **Session Management** - Token-based authentication

## 📱 Supported Platforms

- ✅ Android (minSdkVersion: 21)
- ✅ iOS (iOS 11+)
- 🔜 Web (planned)
- 🔜 Windows (planned)

## 🎨 UI/UX Highlights

- **Material 3 Design** - Modern, clean interface
- **Smooth Animations** - Delightful user interactions
- **Dark Mode Support** - Eye-friendly dark theme
- **Responsive Layout** - Works on all screen sizes
- **Real-time Updates** - Instant message delivery
- **Loading States** - Clear feedback during operations

## 🚀 Key Screens

1. **Splash Screen** - App initialization and routing
2. **Phone Login** - Phone number entry with country selection
3. **OTP Verification** - 6-digit OTP verification
4. **Profile Setup** - User profile creation
5. **Home/Chat List** - Main chat interface with tabs:
   - Chats - Message threads
   - Calls - Call history
   - Status - User stories
   - Profile - User settings

## 📦 Building for Production

### Android Release
```bash
flutter build apk --release
# or for App Bundle
flutter build appbundle --release
```

### iOS Release
```bash
flutter build ipa --release
```

## 🔄 State Management

The app uses **Provider** pattern for state management:

```dart
// Using AuthProvider
Consumer<AuthProvider>(
  builder: (context, authProvider, _) {
    return Text(authProvider.userProfile?.displayName ?? 'User');
  },
)
```

## 🌐 Firestore Collections Structure

```
users/
  {userId}
    ├── uid
    ├── phoneNumber
    ├── displayName
    ├── profileImageUrl
    ├── statusMessage
    └── isOnline

chats/
  {chatId}
    ├── id
    ├── name
    ├── participantIds
    ├── lastMessage
    └── lastMessageTime

messages/
  {messageId}
    ├── chatId
    ├── senderId
    ├── content (encrypted)
    ├── type
    ├── timestamp
    └── isRead

groups/
  {groupId}
    ├── name
    ├── memberIds
    ├── adminId
    └── createdAt
```

## 📲 Firebase Cloud Messaging

Configured for:
- Real-time chat notifications
- Incoming call alerts
- Group notifications
- Message reminders

## 🛠️ Future Enhancements

1. **Message Translation** - Auto-translate messages
2. **AI Smart Replies** - Suggested quick replies
3. **Chat Backup** - Google Drive/iCloud backup
4. **Message Search** - Full-text search across messages
5. **Community Features** - Channels and communities
6. **Payment Integration** - Money transfers
7. **Stickers & GIFs** - Rich media support

## 🐛 Troubleshooting

### App Won't Build
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### Firebase Connection Issues
- Verify `google-services.json` or `GoogleService-Info.plist` is present
- Check Firebase project settings match app package name/bundle ID
- Ensure Firebase services are enabled

### Phone Authentication Not Working
- Verify phone authentication is enabled in Firebase Console
- Check internet connection
- Ensure phone number format is correct (+countrycode phonenumber)

## 📖 Documentation

- [Firebase Setup Guide](FIREBASE_SETUP.md)
- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📞 Support

For issues and questions, please open an issue on GitHub.

## 👨‍💻 Author

Created with ❤️ for modern messaging applications.

---

**Happy Coding! 🚀**
