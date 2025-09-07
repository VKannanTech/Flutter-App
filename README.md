Bank Dashboard
A Flutter-based mobile application for managing financial transactions with drag-and-drop functionality, persistence, and a responsive UI.
Why I Chose This Problem Statement
I chose the Interactive Transaction Dashboard because it aligns with my interest in building intuitive and responsive mobile UIs. The challenge of implementing drag-and-drop functionality, state persistence, and enhanced UX with animations provided an opportunity to showcase my skills in Flutter widget composition and state management.
Prerequisites

Flutter SDK: Version 3.0.0 or higher
Dart: Version 2.17.0 or higher
Android Studio or VS Code with Flutter plugin
An Android/iOS emulator or physical device

Setup Instructions

Clone the Repository:
git clone <your-repo-url>
cd bank_dasbord


Install Dependencies:
flutter pub get


Ensure Assets:

Verify that assets/transactions.json exists in the assets/ folder.
Ensure pubspec.yaml includes the asset declaration:flutter:
assets:
- assets/transactions.json




Run the App:

Open the project in Android Studio.
Select an emulator or connect a physical device.
Click the Run button or use:flutter run





Features

Three Columns: Displays transactions in "Pending," "Completed," and "Flagged for Review" columns with distinct colors (blue, green, orange).
Drag-and-Drop: Move transactions between columns with visual feedback (highlighted columns, scaled cards).
Persistence: Transaction states are saved using shared_preferences and restored on app restart.
Responsive UI: Adapts to different mobile screen sizes using LayoutBuilder.
Theme Toggle: Switch between Light and Dark modes via an animated button in the AppBar.
Animations: Fade-in for transactions and columns, scale animation during drag.
Enhanced Header: AppBar with title "Bank Transaction Manager" and subtitle "Organize Your Finances".
Summary Section: Displays total transactions, pending transactions, completed transactions, and their amounts at the top.
Undo Last Action: Revert the last drag-and-drop action with a button.
Sort Transactions: Sort Pending and Completed columns by amount (ascending) with buttons.
Notification Toast: Shows a brief message when a transaction is moved or sorted.

Dependencies

provider: ^6.0.5 - For state management.
shared_preferences: ^2.0.15 - For persisting transaction states.
flutter_animate: ^4.5.2 - For animations.

How to Use

Launch the app to see transactions loaded from assets/transactions.json.
Drag a transaction card to another column to change its status (e.g., from Pending to Completed).
Observe the summary section for updated counts and amounts.
Use the "Undo" button to revert the last move.
Use "Sort Pending" or "Sort Completed" buttons to sort by amount.
Check the toast notifications for action confirmation.
Use the theme toggle button in the AppBar to switch between Light and Dark modes.
Close and reopen the app to verify transaction states are preserved.

Code Structure

lib/models/transaction.dart: Transaction model with JSON serialization.
lib/providers/transaction_provider.dart: Manages transaction state, persistence, undo, sorting, and summary calculations.
lib/providers/theme_provider.dart: Manages theme switching.
lib/screens/dashboard_screen.dart: Main screen with three-column layout, summary section, and extra feature buttons.
lib/widgets/transaction_card.dart: Custom widget for transaction items with animations.
lib/widgets/column_list.dart: Widget for each column with drag-and-drop and color feedback.
lib/theme.dart: Defines Light and Dark themes with interaction colors.
lib/main.dart: App entry point with providers.

Notes

Built and tested using Android Studio with Flutter 3.10.0.
The drag-and-drop feature works best on emulators/devices supporting touch gestures.
The UI is optimized for both portrait and landscape orientations with animations and responsive sizing.
The debug banner is disabled in the release build for a cleaner presentation (set debugShowCheckedModeBanner: false in main.dart).
