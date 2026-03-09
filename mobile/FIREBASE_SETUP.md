# Firebase Setup Guide for LetsConnect

## Prerequisites
- Google Cloud Project
- Firebase Project
- Flutter SDK (3.22.2 or later)

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add Project"
3. Enter "letsconnect" as project name
4. Accept the terms and create the project

## Step 2: Enable Firebase Services

### Authentication
1. In Firebase Console, go to "Authentication"
2. Click "Get Started"
3. Select "Phone" as sign-in method
4. Enable "Phone Number" authentication
5. Add your phone numbers to the whitelist (optional, for testing)

### Firestore Database
1. In Firebase Console, go to "Firestore Database"
2. Click "Create Database"
3. Select "Start in test mode" (for development)
4. Select a location (e.g., us-central1)
5. Create the database

### Cloud Storage
1. In Firebase Console, go to "Cloud Storage"
2. Click "Get Started"
3. Accept the default settings
4. Create the bucket

### Cloud Messaging (FCM)
1. In Firebase Console, go to "Cloud Messaging"
2. Copy your Server API Key
3. Note the Sender ID for mobile configuration

## Step 3: Android Configuration

1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/` directory
3. Update `android/build.gradle`:
   ```gradle
   dependencies {
     classpath 'com.google.gms:google-services:4.3.15'
   }
   ```
4. Update `android/app/build.gradle`:
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

## Step 4: iOS Configuration

1. Download `GoogleService-Info.plist` from Firebase Console
2. Open `ios/Runner.xcworkspace` in Xcode
3. Drag and drop `GoogleService-Info.plist` into the project
4. Ensure it's added to the Runner target

### Update iOS Permissions (ios/Runner/Info.plist):

```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access for video calls</string>

<key>NSMicrophoneUsageDescription</key>
<string>We need microphone access for calls and voice messages</string>

<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photos for sharing</string>

<key>NSPhotoLibraryAddUsageDescription</key>
<string>We need to save photos to your library</string>

<key>NSContactsUsageDescription</key>
<string>We need access to your contacts</string>
```

## Step 5: Firestore Security Rules

Set the following security rules in Firestore:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth.uid != null;
      allow create, write: if request.auth.uid == userId;
    }

    // Chats collection
    match /chats/{chatId} {
      allow read: if request.auth.uid != null && 
                      request.auth.uid in resource.data.participantIds;
      allow create: if request.auth.uid != null;
      allow write: if request.auth.uid != null && 
                       request.auth.uid in resource.data.participantIds;
    }

    // Messages collection
    match /messages/{messageId} {
      allow read: if request.auth.uid != null;
      allow create: if request.auth.uid == request.resource.data.senderId;
      allow write: if request.auth.uid == resource.data.senderId;
      allow delete: if request.auth.uid == resource.data.senderId;
    }

    // Groups collection
    match /groups/{groupId} {
      allow read: if request.auth.uid != null && 
                      request.auth.uid in resource.data.memberIds;
      allow create: if request.auth.uid != null;
      allow write: if request.auth.uid == resource.data.adminId;
    }

    // Scheduled messages collection
    match /scheduled_messages/{messageId} {
      allow read, write: if request.auth.uid == request.resource.data.senderId;
    }

    // Status collection
    match /status/{statusId} {
      allow read: if request.auth.uid != null;
      allow create, write: if request.auth.uid == request.resource.data.userId;
      allow delete: if request.auth.uid == resource.data.userId;
    }
  }
}
```

## Step 6: Cloud Storage Rules

Set the following security rules in Cloud Storage:

```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /media/{userId}/{allPaths=**} {
      allow read, write: if request.auth.uid == userId;
    }
    match /avatars/{userId}/{allPaths=**} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
  }
}
```

## Step 7: Running the App

### Android
```bash
flutter run
```

### iOS
```bash
flutter run -t ios
```

## Testing Phone Authentication

During development, you can use Firebase's test phone numbers:
- +1 5555555556
- +1 5555555554

To use these numbers, you need to add test phone numbers in Firebase Console:
Authentication → Phone → Test phone numbers

## Troubleshooting

### "google-services.json not found"
- Ensure `android/app/google-services.json` exists
- Run `flutter clean` and rebuild

### "GoogleService-Info.plist not found"
- Ensure the file is in Xcode and added to the Runner target
- Run `flutter clean` and rebuild

### Phone authentication not working
- Check that phone authentication is enabled in Firebase Console
- Verify the app package name/bundle ID matches your Firebase project
- Check your internet connection

## Next Steps

1. Implement Cloud Functions for:
   - Sending scheduled messages
   - Managing user presence
   - Message reminders
   
2. Set up Firestore backups for data safety

3. Configure Firebase Analytics for app usage tracking

4. Implement Firebase Crashlytics for error tracking
