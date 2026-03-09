# LetsConnect

A cross-platform messaging application inspired by WhatsApp, built with Flutter for mobile and Firebase for the backend. The repository is organized as follows:

```
LetsConnect/
 ├── mobile/                # Flutter mobile application
 │    ├── lib/              # Dart code libraries
 │    ├── ui/               # Presentation layer components
 │    ├── services/         # Business logic and API wrappers
 │    ├── models/           # Data models
 │    └── main.dart         # Entry point for the Flutter app
 │
 ├── backend/               # Server-side code and configuration
 │    ├── firebase/         # Firebase project configuration files
 │    ├── cloud_functions/  # Callable/cloud functions
 │
 ├── scheduling_engine/     # Placeholder for scheduling subsystem
 │
 ├── ai_features/           # AI-related modules and experiments
 │
 ├── docs/                  # Documentation, design notes, etc.
 │
 └── README.md              # This file
```

## Technology Stack

**Frontend**
- Flutter (latest stable)
- Dart

**Backend**
- Firebase

**Services**
- Firebase Auth
- Firestore
- Firebase Storage
- Firebase Cloud Messaging
- Firebase Functions

**Real-time Communication**
- WebRTC

**Security**
- End-to-End Encryption (Signal Protocol concept)

## Core Features (WhatsApp Level)

### Account System
- Phone number authentication
- OTP verification
- User profile creation
- Profile photo
- Status message

Online / offline presence

Messaging

One to one chat
Group chat
Media sharing
Images
Videos
Documents
Voice messages
Typing indicators
Message read receipts
Delivered indicators

Calls

Voice calls
Video calls
WebRTC implementation

Group System

Create group
Add members
Remove members
Admin roles
Group description
Group icon

Status System

24 hour disappearing stories
Image stories
Text stories
Video stories

Push Notifications

Real time push using Firebase Cloud Messaging.

--------------------------------
ADVANCED FEATURES (NEW)
--------------------------------

Scheduled Messaging

User can select date and time.
Message automatically sent.

Auto Message Reminder

Remind user if message not replied within time.

AI Smart Reply Suggestions

Suggest quick replies.

Message Translation

Auto translate messages.

Chat Backup

Google Drive and iCloud backup support.

Multi Device Login

Login on multiple devices.

Message Reactions

Emoji reactions.

Message Edit

Edit sent messages.

Disappearing Messages

Auto delete timer.

Pinned Chats

Pin important conversations.

Advanced Search

Search messages, files, media.

--------------------------------
SECURITY FEATURES
--------------------------------

End to End Encryption
Secure key exchange
Encrypted message storage
JWT session tokens
Rate limiting

--------------------------------
UI REQUIREMENTS
--------------------------------

Design must be similar to WhatsApp functionality but visually different.

Use:

Material 3
Modern chat bubbles
Smooth animations
Dark mode
Light mode

Screens required:

Splash Screen
Phone Login Screen
OTP Verification Screen
Profile Setup
Home Chat List
Chat Screen
Group Screen
Call Screen
Status Screen
Settings
Scheduled Messages Screen

--------------------------------
PROJECT STRUCTURE
--------------------------------

Generate full Flutter architecture using:

Clean Architecture
Feature modules
Provider or Riverpod state management
Repository pattern
Service layer

--------------------------------
OUTPUT REQUIREMENTS
--------------------------------

Generate:

1. Full Flutter project
2. All dependencies configured
3. Firebase configuration
4. WebRTC integration
5. Scheduling engine
6. Secure encryption layer
7. Proper folder structure
8. Production level code
9. README with setup instructions

Ensure:

The project builds successfully using:

flutter pub get
flutter run

Do not stop midway.

If any dependency conflicts appear, automatically fix them.

Continue generating code until the entire application is complete.