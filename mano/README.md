# Mano - Flutter App

A Flutter mobile application with Firebase Authentication and Supabase Storage.

## Features

- 🔐 **Authentication** (Firebase Auth)
  - Sign In with email/password
  - Sign Up with email/password
  - Forgot Password (email reset link)
  - Email verification
- 📦 **Storage** (Supabase)
  - Media file uploads
  - Avatar/profile picture storage
- 🎨 **UI/UX**
  - Material Design 3
  - Light & Dark theme support
  - Animated splash screen
  - Form validation with real-time feedback
  - Password strength indicator

## Tech Stack

| Technology | Purpose |
|------------|---------|
| Flutter | Cross-platform mobile framework |
| Provider | State management |
| Firebase Auth | User authentication |
| Supabase | Media/file storage |
| go_router | Navigation & routing |
| Google Fonts | Typography (Poppins) |

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── firebase_options.dart        # Firebase configuration
├── core/
│   ├── constants/
│   │   └── app_constants.dart   # App-wide constants
│   └── theme/
│       └── app_theme.dart       # Light & dark themes
├── features/
│   ├── auth/
│   │   └── pages/
│   │       ├── sign_in_page.dart
│   │       ├── sign_up_page.dart
│   │       └── forgot_password_page.dart
│   ├── home/
│   │   └── pages/
│   │       └── home_page.dart
│   └── splash/
│       └── pages/
│           └── splash_page.dart
├── providers/
│   └── auth_provider.dart       # Authentication state management
├── router/
│   └── app_router.dart          # Navigation routes
└── shared/
    └── widgets/
        ├── auth_header.dart     # Reusable auth page header
        ├── custom_text_field.dart
        └── loading_button.dart
```

## Setup Instructions

### 1. Prerequisites

- Flutter SDK (3.0.0+)
- Dart SDK (3.0.0+)
- Firebase account
- Supabase account

### 2. Firebase Setup

1. Create a new Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Enable **Email/Password** authentication in Firebase Console:
   - Go to Authentication → Sign-in method → Email/Password → Enable
3. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```
4. Configure Firebase for your app:
   ```bash
   flutterfire configure
   ```
   This will generate `lib/firebase_options.dart` with your actual config values.

5. For Android: Download `google-services.json` and place it in `android/app/`
6. For iOS: Download `GoogleService-Info.plist` and add it to `ios/Runner/`

### 3. Supabase Setup

1. Create a new project at [supabase.com](https://supabase.com)
2. Create storage buckets:
   - `avatars` - for profile pictures
   - `media` - for general media files
3. Set bucket policies (public or authenticated access as needed)
4. Get your project URL and anon key from Settings → API

### 4. Environment Configuration

Update `lib/main.dart` with your Supabase credentials:

```dart
await Supabase.initialize(
  url: 'YOUR_SUPABASE_URL',
  anonKey: 'YOUR_SUPABASE_ANON_KEY',
);
```

Or use `--dart-define` when running:
```bash
flutter run \
  --dart-define=SUPABASE_URL=your_url \
  --dart-define=SUPABASE_ANON_KEY=your_key
```

### 5. Install Dependencies

```bash
flutter pub get
```

### 6. Run the App

```bash
flutter run
```

## Authentication Flow

```
App Launch
    ↓
Splash Screen (2s)
    ↓
Check Auth State
    ↓
[Authenticated] → Home Page
[Not Authenticated] → Sign In Page
    ↓
Sign In ←→ Sign Up
    ↓
Forgot Password (from Sign In)
```

## Adding Supabase Storage

To upload files to Supabase, use the `supabase_flutter` package:

```dart
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

// Upload a file
Future<String> uploadFile(File file, String bucket, String path) async {
  await supabase.storage.from(bucket).upload(path, file);
  final url = supabase.storage.from(bucket).getPublicUrl(path);
  return url;
}
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request
