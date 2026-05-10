# 📋 Flutter Task Manager App

A feature-rich Task Manager mobile application built with Flutter, Firebase Authentication, Cloud Firestore, and REST API integration.

---

## 🚀 Features

- **User Authentication** — Sign Up, Login, Logout via Firebase Auth
- **Task CRUD** — Add, Edit, Delete, and complete tasks stored in Cloud Firestore
- **Motivational Quotes** — Fetched from `api.quotable.io/random`
- **Task Filtering** — Filter by All / Pending / Completed using tabs
- **Clean UI** — Material Design 3, form validation, loading indicators, error handling

---

## 📁 Folder Structure

```
lib/
├── screens/
│   ├── auth_wrapper.dart       # Decides Login vs Home based on auth state
│   ├── login_screen.dart       # User login UI
│   ├── signup_screen.dart      # User sign-up UI
│   ├── home_screen.dart        # Task list with quote card
│   └── add_edit_task_screen.dart  # Add/Edit task form
├── services/
│   ├── auth_service.dart       # Firebase Auth logic
│   ├── task_service.dart       # Firestore CRUD operations
│   └── quote_service.dart      # REST API quote fetching
├── models/
│   ├── task_model.dart         # Task data model
│   └── quote_model.dart        # Quote data model
├── widgets/
│   ├── custom_button.dart      # Reusable button widget
│   ├── custom_text_field.dart  # Reusable text field widget
│   ├── task_card.dart          # Task list item card
│   └── quote_card.dart         # Motivational quote display card
├── firebase_options.dart       # Firebase configuration (replace with yours)
└── main.dart                   # App entry point
```

---

## 🔧 Setup Instructions

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio or VS Code
- Firebase account

---

### Step 1: Clone the Repository
```bash
git clone <your-repo-link>
cd task_manager_app
```

### Step 2: Install Flutter Dependencies
```bash
flutter pub get
```

### Step 3: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add Project"** → Enter a project name → Continue
3. Enable **Google Analytics** (optional) → Create Project

### Step 4: Set Up Firebase Authentication

1. In Firebase Console → **Authentication** → **Get Started**
2. Under **Sign-in method**, enable **Email/Password**
3. Click **Save**

### Step 5: Set Up Cloud Firestore

1. In Firebase Console → **Firestore Database** → **Create Database**
2. Choose **Start in test mode** (for development)
3. Select a Firestore location → Done

**Apply Security Rules** (for production):
Go to **Firestore → Rules** and paste the contents of `firestore.rules`:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /tasks/{taskId} {
      allow read, write: if request.auth != null && request.auth.uid == resource.data.userId;
      allow create: if request.auth != null && request.auth.uid == request.resource.data.userId;
    }
  }
}
```

### Step 6: Add Android App to Firebase

1. In Firebase Console → **Project Settings** → **Add App** → Android icon
2. **Android package name**: `com.example.task_manager_app`
3. Click **Register App**
4. **Download `google-services.json`**
5. Replace the placeholder file at: `android/app/google-services.json`

### Step 7: Configure Firebase in Flutter

**Option A — Using FlutterFire CLI (recommended):**
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
This auto-generates `lib/firebase_options.dart` with your project values.

**Option B — Manual:**
1. Open `lib/firebase_options.dart`
2. Replace all `YOUR_*` placeholder values with values from:
   - Firebase Console → Project Settings → Your Apps → SDK setup and configuration

### Step 8: Create Firestore Index

The app queries tasks by `userId` and orders by `date`. Create the composite index:
1. Run the app — Firestore will show a console error with a direct link to create the index
2. Click the link, then click **Create Index**

Or manually in Firebase Console → Firestore → **Indexes** → Add index:
- Collection: `tasks`
- Fields: `userId` (Ascending), `date` (Descending)

### Step 9: Run the App

```bash
# List connected devices
flutter devices

# Run on Android
flutter run

# Build APK
flutter build apk --release
```

APK location: `build/app/outputs/flutter-apk/app-release.apk`

---

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `firebase_core` | ^2.24.2 | Firebase initialization |
| `firebase_auth` | ^4.16.0 | User authentication |
| `cloud_firestore` | ^4.14.0 | Task data storage |
| `http` | ^1.1.2 | REST API calls |
| `intl` | ^0.18.1 | Date formatting |

---

## 🎯 Evaluation Criteria Coverage

| Criteria | Implementation |
|----------|---------------|
| Flutter UI & Navigation | Material Design 3, TabBar, Navigator, clean responsive layout |
| Firebase Authentication | Email/Password Sign Up, Login, Logout with error handling |
| Firestore CRUD | Add, Edit, Delete, Toggle Complete — real-time stream |
| REST API Integration | `api.quotable.io/random` — quote + author displayed |
| Code Structure | Proper MVC separation: screens, services, models, widgets |
| Performance & Error Handling | Loading indicators, SnackBar errors, form validation |

---

## 📱 Screenshots

> Add screenshots of Login, Sign Up, Home, and Add Task screens here.

---

## ⚠️ Important Notes

- Replace `google-services.json` with your own before running
- Replace placeholder values in `firebase_options.dart`
- Ensure Firestore composite index is created for `userId + date` query
- App tested and working on Android API 21+
