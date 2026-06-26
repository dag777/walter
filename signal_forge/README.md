# SignalForge

SignalForge is an opinionated AI biographer that interviews you daily to generate social media posts.

## Tech Stack
- **Frontend**: Flutter (Riverpod, Material 3)
- **Backend**: Firebase Functions (TypeScript)
- **Database**: Cloud Firestore
- **Storage**: Firebase Storage
- **AI**: Google Vertex AI (Gemini), Cloud Text-to-Speech, Cloud Speech-to-Text

## Setup Instructions

### 1. Prerequisites
- Flutter SDK installed
- Node.js installed
- Firebase CLI installed (`npm install -g firebase-tools`)
- Google Cloud Project with Billing enabled

### 2. Firebase Setup
1. Create a new Firebase project in the [Firebase Console](https://console.firebase.google.com/).
2. Enable **Authentication** (Email/Password, Google, Apple).
3. Enable **Firestore Database**.
4. Enable **Storage**.
5. Upgrade to the **Blaze Plan** (Pay as you go) to use Cloud Functions and Google Cloud APIs.

### 3. Google Cloud APIs
Enable the following APIs in the [Google Cloud Console](https://console.cloud.google.com/):
- Vertex AI API
- Cloud Text-to-Speech API
- Cloud Speech-to-Text API

### 4. Project Initialization
1. Clone the repository.
2. Navigate to the project root:
   ```bash
   cd signal_forge
   ```
3. Install Flutter dependencies:
   ```bash
   flutter pub get
   ```
4. Configure Firebase for Flutter:
   ```bash
   flutterfire configure
   ```
   Follow the prompts to select your project and platforms (iOS, Android).

### 5. Backend Setup
1. Navigate to the functions directory:
   ```bash
   cd functions
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Deploy Cloud Functions:
   ```bash
   firebase deploy --only functions
   ```
4. Deploy Security Rules:
   ```bash
   firebase deploy --only firestore,storage
   ```

### 6. Platform Specifics

#### iOS
- Open `ios/Runner.xcworkspace` in Xcode.
- Add the "Sign in with Apple" capability.
- Add `NSMicrophoneUsageDescription` to `Info.plist`.

#### Android
- Ensure your SHA-1 and SHA-256 fingerprints are added to the Firebase Console.
- Enable Google Sign-In in Firebase Authentication.

## Running the App
```bash
flutter run
```
