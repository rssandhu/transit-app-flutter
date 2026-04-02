# Smart Transit

Smart Transit is a Flutter mobile application prototype for planning public transit trips.  
It was built as an MVP for an academic assignment and demonstrates functional navigation, mock authentication, trip search/filtering, route details, and in-trip status feedback.

## Features

- Onboarding / welcome screens
- Mock login with validation
- Home dashboard with nearby routes
- Trip planner with filters
- Route details with stop timeline
- In-trip screen with ETA and progress bar
- Loading, success, and error feedback
- Reusable UI components
- Layered project structure using UI, business logic, and data layers

## Tech Stack

- Flutter
- Dart
- Provider for state management
- Google Fonts
- Smooth Page Indicator

## Project Structure

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/
│   └── utils/
├── data/
│   ├── models/
│   └── repositories/
├── viewmodels/
└── ui/
    ├── screens/
    └── widgets/
```

## App Flow

1. Onboarding
2. Login
3. Home
4. Plan Trip
5. Route Details
6. In Trip

## Assignment Requirements Covered

This project was designed to meet the following assignment requirements:

- Functional mobile app prototype
- Same transit concept from the earlier prototype
- At least 2 implemented features
- Functional navigation across screens
- Dynamic data displayed in the UI
- At least one validated form
- Loading, success, and error states
- Responsive layout and reusable components
- Clear separation of UI, business logic, and data layers

## Implemented Features

### 1. Mock Authentication
The app includes a login form with validation for:
- Required email
- Valid email format
- Required password
- Minimum password length

Demo credentials:
- Email: `student@test.com`
- Password: `123456`

### 2. Trip Planning and Filtering
The app lets the user:
- Enter a starting point
- Enter a destination
- Choose a filter such as:
  - Fastest
  - Few transfers
  - Cheapest
- View trip results dynamically in the UI

## How to Run

1. Install Flutter.
2. Open the project in Android Studio or VS Code.
3. Run:

```bash
flutter pub get
flutter run
```

## Packages Used

- `provider`
- `google_fonts`
- `smooth_page_indicator`
- `cupertino_icons`

## Screens

- Onboarding Screen
- Login Screen
- Home Screen
- Plan Trip Screen
- Route Details Screen
- In Trip Screen

## Notes

- This app uses mock/local data for demonstration purposes.
- It is designed as an academic MVP prototype, not a production transit system.
- The code is organized to make it easy to expand later with Firebase, SQLite, or API integration.

## Author
Ramandeep Singh
Course: Assignment 4  
Project: Smart Transit