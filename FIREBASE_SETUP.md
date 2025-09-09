# Firebase Setup Guide for Balakone Mobile App

This guide will help you set up Firebase integration for your Flutter e-commerce app.

## Prerequisites

1. A Firebase project (create one at [Firebase Console](https://console.firebase.google.com/))
2. Flutter development environment set up
3. Android Studio / Xcode for platform-specific configuration

## Step 1: Install Dependencies

The Firebase dependencies have already been added to your `pubspec.yaml`:

```yaml
dependencies:
  firebase_core: ^2.24.2
  firebase_auth: ^4.15.3
  firebase_database: ^10.4.0
  cloud_firestore: ^4.13.6
```

Run the following command to install the dependencies:

```bash
flutter pub get
```

## Step 2: Firebase Project Configuration

### 2.1 Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter your project name (e.g., "balakone-mobile-app")
4. Enable Google Analytics (optional)
5. Create the project

### 2.2 Enable Authentication

1. In your Firebase project, go to "Authentication" in the left sidebar
2. Click "Get started"
3. Go to "Sign-in method" tab
4. Enable "Email/Password" authentication
5. Optionally enable other providers (Google, Facebook, etc.)

### 2.3 Enable Realtime Database

1. In your Firebase project, go to "Realtime Database" in the left sidebar
2. Click "Create Database"
3. Choose "Start in test mode" for development (you can secure it later)
4. Select a location for your database
5. Note down your database URL (it will look like: `https://your-project-id-default-rtdb.firebaseio.com`)

## Step 3: Platform Configuration

### 3.1 Android Configuration

1. In Firebase Console, click "Add app" and select Android
2. Enter your Android package name (found in `android/app/build.gradle` as `applicationId`)
3. Download the `google-services.json` file
4. Place the `google-services.json` file in `android/app/` directory
5. Update `android/build.gradle`:

```gradle
buildscript {
    dependencies {
        classpath 'com.google.gms:google-services:4.3.15'
    }
}
```

6. Update `android/app/build.gradle`:

```gradle
apply plugin: 'com.google.gms.google-services'

dependencies {
    implementation platform('com.google.firebase:firebase-bom:32.7.0')
    implementation 'com.google.firebase:firebase-analytics'
    implementation 'com.google.firebase:firebase-auth'
    implementation 'com.google.firebase:firebase-database'
}
```

### 3.2 iOS Configuration

1. In Firebase Console, click "Add app" and select iOS
2. Enter your iOS bundle ID (found in `ios/Runner/Info.plist` as `CFBundleIdentifier`)
3. Download the `GoogleService-Info.plist` file
4. Add the `GoogleService-Info.plist` file to your Xcode project:
   - Open `ios/Runner.xcworkspace` in Xcode
   - Right-click on "Runner" in the project navigator
   - Select "Add Files to Runner"
   - Choose the `GoogleService-Info.plist` file
   - Make sure "Copy items if needed" is checked
   - Add to target "Runner"

## Step 4: Update Firebase Configuration

Update the Firebase configuration in `lib/core/services/firebase_config.dart` with your actual Firebase project details:

```dart
class FirebaseConfig {
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'your-actual-web-api-key',
    appId: 'your-actual-web-app-id',
    messagingSenderId: 'your-actual-messaging-sender-id',
    projectId: 'your-actual-project-id',
    authDomain: 'your-actual-project-id.firebaseapp.com',
    databaseURL: 'https://your-actual-project-id-default-rtdb.firebaseio.com',
    storageBucket: 'your-actual-project-id.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'your-actual-android-api-key',
    appId: 'your-actual-android-app-id',
    messagingSenderId: 'your-actual-messaging-sender-id',
    projectId: 'your-actual-project-id',
    databaseURL: 'https://your-actual-project-id-default-rtdb.firebaseio.com',
    storageBucket: 'your-actual-project-id.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'your-actual-ios-api-key',
    appId: 'your-actual-ios-app-id',
    messagingSenderId: 'your-actual-messaging-sender-id',
    projectId: 'your-actual-project-id',
    databaseURL: 'https://your-actual-project-id-default-rtdb.firebaseio.com',
    storageBucket: 'your-actual-project-id.appspot.com',
    iosBundleId: 'com.example.ecommerceApp', // Update with your actual bundle ID
  );
}
```

You can find these values in:
- **Android**: `google-services.json` file
- **iOS**: `GoogleService-Info.plist` file
- **Web**: Firebase Console > Project Settings > General > Your apps

## Step 5: Database Security Rules

Update your Realtime Database security rules in Firebase Console:

```json
{
  "rules": {
    "categories": {
      ".read": true,
      ".write": "auth != null"
    },
    "products": {
      ".read": true,
      ".write": "auth != null"
    },
    "userFavorites": {
      "$uid": {
        ".read": "$uid === auth.uid",
        ".write": "$uid === auth.uid"
      }
    },
    "userCart": {
      "$uid": {
        ".read": "$uid === auth.uid",
        ".write": "$uid === auth.uid"
      }
    }
  }
}
```

## Step 6: Data Management

1. Run your app
2. Navigate to the admin panel (you can add a button or use the route `/admin`)
3. Check database status to see if Firebase is connected
4. The app will automatically use static fallback data if Firebase is empty or unavailable
5. Add your own data to Firebase through the admin panel or Firebase Console

## Step 7: Testing

1. Test authentication by creating a new account
2. Test data loading from Firebase
3. Test real-time updates
4. Test data migration

## Features Included

### Authentication
- Email/Password sign up and sign in
- Password reset
- User profile management
- Sign out functionality

### Database
- Real-time data synchronization
- Product and category management
- User favorites
- Shopping cart
- Search functionality

### Data Management
- Read data from Firebase Realtime Database
- Automatic fallback to static data when database is empty
- Real-time data synchronization
- Database status monitoring

### Admin Panel
- Database status monitoring
- Firebase connection testing
- Data viewing and management

## Troubleshooting

### Common Issues

1. **Firebase not initialized**: Make sure you've updated the configuration with your actual project details
2. **Authentication not working**: Check that Email/Password is enabled in Firebase Console
3. **Database access denied**: Verify your security rules allow the operations you're trying to perform
4. **Platform-specific issues**: Ensure you've properly configured the platform-specific files

### Getting Help

- Check Firebase documentation: https://firebase.google.com/docs
- FlutterFire documentation: https://firebase.flutter.dev/
- Firebase Console: https://console.firebase.google.com/

## Next Steps

1. Set up your Firebase project with the actual configuration
2. Test the authentication flow
3. Migrate your data using the admin panel
4. Customize the security rules for production
5. Add additional Firebase features as needed (Cloud Storage, Cloud Functions, etc.)
