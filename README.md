# StudyNest — Study Session Planner

A clean, modern Flutter application for planning and tracking study sessions. Built with a purple-and-orange design system, StudyNest helps students organize upcoming study sessions, monitor pending vs. completed work, and track their completion rate.

## Screenshots

| Login | Home | Add Session | Profile |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/studynestlogin.JPG" width="200" alt="Login Screen" /> | <img src="screenshots/studynestHome.JPG" width="200" alt="Home Screen" /> | <img src="screenshots/studynestNewSession.JPG" width="200" alt="Add Session Modal" /> | <img src="screenshots/studynestProfile.JPG" width="200" alt="Profile Screen" /> |

## Features

- **Authentication & Loading State**: Purple gradient login screen with email and password inputs, password visibility toggle, and an interactive `"Signing in..."` loading state.
- **Home Dashboard & Empty State**: Personalized greeting, overlapping `Total` / `Pending` / `Done` stat cards, an upcoming sessions list with status badges (`Pending` and `Done`), and a dedicated empty state when no sessions are scheduled.
- **Add Study Session Modal**: Circular `+` floating action button that opens a bottom sheet with title and description fields, native date and time pickers, and empty-title validation.
- **Profile & Progress Summary**: User profile header with initials avatar, dynamic session counts, next pending session, completion rate calculation, and logout navigation reset.

## Tech Stack

- **Framework**: Flutter (Material Design)
- **Language**: Dart (`sdk: ^3.13.3`)
- **Packages**: `cupertino_icons: ^1.0.8`, `flutter_lints: ^6.0.0`

## Project Structure

```text
lib/
├── main.dart
├── model/
│   └── study_session_model.dart
├── utils/
│   └── app_colors.dart
└── view/
    ├── components/
    │   └── custom_text_field.dart
    └── screens/
        ├── auth/
        │   └── login_screen.dart
        └── main_screen/
            └── bottom_nav_screens/
                ├── add_session_screen.dart
                ├── home_screen.dart
                ├── main_bottom_nav_screen.dart
                └── profile_screen.dart
```

## Design Tokens (`lib/utils/app_colors.dart`)

| Token | Hex | Usage |
| --- | --- | --- |
| `primaryPurple` | `#635BFF` | Headers, primary buttons, active nav, outlines |
| `lightPurple` | `#8A82FF` | Login gradient bottom |
| `darkPurple` | `#5349E0` | Login gradient top |
| `orangeButton` | `#FFA726` | Login CTA, FAB, profile avatar |
| `pureWhite` | `#FFFFFF` | Cards, inputs, bottom sheet surface |

## Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/AqSa-55dev/study_nest.git
   cd study_nest
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run static analysis**
   ```bash
   flutter analyze
   ```

4. **Launch the app**
   ```bash
   flutter run
   ```
