<img src="android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png" width="88" alt="TripPack app icon">

# TripPack

**My first mobile app · Fall 2025**  
Built with Flutter, Dart, Firebase Authentication, and Cloud Firestore.

TripPack keeps travel dates and notes together. Give a trip a name, pick a start and end date, and write down the details you want to remember. Open the trip again to update your plans without losing the rest of your notes.

## First release and future plans

This is the first version of TripPack. I started with the essentials of a personal travel journal — a place to save trips, dates, and notes. My long-term goal is to grow TripPack into a more comprehensive travel planner that helps people organize a trip before departure, manage plans along the way, and revisit their experiences afterward.

## About the project

I built TripPack to learn how the pieces of a mobile app fit together, from the first sign-in screen to saving and retrieving data. A trip follows a simple path through the app. The form collects the details, a view model handles the action, and a repository writes the record to Firestore. The home screen listens for changes, so the list updates as trips are added, edited, or deleted.

For example, you could create a weekend trip to İzmir, save a ferry departure time in the notes, and adjust the return date later. The list shows the most recently created trips first.

## Inside the app

| Feature | Implementation |
| --- | --- |
| Account access | [Email and password registration, sign-in, password reset, and sign-out](lib/services/auth_service.dart) |
| Trip planning | [A form for the title, travel dates, and notes](lib/views/add_trip_page.dart) |
| Trip details | [A dedicated screen for each saved trip](lib/views/trip_detail_page.dart) |
| Live updates | [A Firestore stream for the signed-in user's trips](lib/services/trip_repository.dart) |

The code follows an MVVM structure. [Views](lib/views/) render the screens, [view models](lib/viewmodels/) handle user actions, and [services](lib/services/) communicate with Firebase.

## Run TripPack locally

You need Flutter with Dart 3.10.3 or a compatible 3.x release, the Firebase CLI, and the FlutterFire CLI. The repository excludes project-specific Firebase configuration.

1. Clone the app and install its dependencies.

   ```sh
   git clone https://github.com/moonwsb/trip_app.git
   cd trip_app
   flutter pub get
   ```

2. In your Firebase project, enable Email/Password authentication and create a Cloud Firestore database. Restrict access to `users/{uid}/trips/{tripId}` to the authenticated user whose ID matches `uid`.

3. Connect the app to your Firebase project. Select your target platform when prompted. This generates the `lib/firebase_options.dart` file used by [main.dart](lib/main.dart).

   ```sh
   firebase login
   flutterfire configure
   flutter run
   ```

The dependency manifest was reconstructed from the original lockfile. The original release version and icon generation settings were unavailable.
