# SomAI Assistant

AI-Powered Virtual Assistant Mobile Application for Task Automation and Natural Language Interaction.

Bachelor Thesis project: **SomAI Assistant**, a Flutter and Firebase assistant for Somali and English language users.

## Technology Stack

- Flutter with Material 3 UI
- Firebase Authentication
- Cloud Firestore
- Firebase Cloud Messaging
- Firebase Storage
- Speech-to-Text
- Text-to-Speech
- Provider-based MVVM state management
- Repository pattern for Firestore access

## Firebase Project

Configured Firebase project:

- Project ID: `somaliai`
- Realtime Database URL: `https://somaliai-default-rtdb.firebaseio.com/`
- Firestore is used for the thesis database schema and app data.

## Firestore Schema

Top-level collections implemented by the app:

- `users/{userId}`
  - `userId`
  - `displayName`
  - `email`
  - `authProvider`
  - `createdAt`
  - `lastActive`

- `preferences/{userId}`
  - `userId`
  - `responseVerbosity`
  - `preferredLanguage`
  - `voiceGender`
  - `privacyMode`
  - `serviceTokens`

- `sessions/{sessionId}`
  - `sessionId`
  - `userId`
  - `startTime`
  - `endTime`
  - `dialogueTurns`

- `dialogueTurns/{turnId}`
  - `turnId`
  - `sessionId`
  - `timestamp`
  - `userUtterance`
  - `intent`
  - `slots`
  - `systemResponse`
  - `taskOutcome`

- `tasks/{taskId}`
  - `taskId`
  - `userId`
  - `taskType`
  - `parameters`
  - `status`
  - `createdAt`
  - `completedAt`
  - `errorLog`

- `feedbackLogs/{logId}`
  - `logId`
  - `userId`
  - `sessionId`
  - `rating`
  - `comment`
  - `timestamp`

## Folder Structure

```text
lib/
  models/
    firestore_models.dart
    chat_message.dart
    conversation.dart
    task_item.dart
  repositories/
    somai_repository.dart
  services/
    auth_service.dart
    ai_service.dart
    messaging_service.dart
    schedule_sync_service.dart
    text_to_speech_service.dart
    voice_service.dart
    firebase_storage_service.dart
  providers/
    app_state.dart
  screens/
    chat_screen.dart
    login_screen.dart
    tasks_screen.dart
    settings_screen.dart
    history_screen.dart
    dashboard_screen.dart
  widgets/
  theme/
  firebase_options.dart
  main.dart
```

## Setup

1. Install dependencies:

```bash
flutter pub get
```

2. In Firebase Console, enable:

- Email/Password Authentication
- Google Sign-In
- Cloud Firestore
- Firebase Cloud Messaging
- Firebase Storage

3. Add platform Firebase config files if you regenerate the project:

```bash
flutterfire configure
```

4. Run the app:

```bash
flutter run
```

## Notes

- User registration and login create `users/{userId}` and default `preferences/{userId}` documents.
- Chat messages create a session in `sessions` and each user/assistant exchange is saved in `dialogueTurns`.
- Reminders and schedules are stored in the top-level `tasks` collection.
- Settings update personalization data in `preferences`.
- Feedback ratings are saved in `feedbackLogs`.
