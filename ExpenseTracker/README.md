# Expense Tracker (iOS)

A UIKit iPhone app demonstrating three functional screens, scroll-based interaction, a swipe gesture, and local data persistence.

## Open and run
1. Extract `ExpenseTracker_Submission.zip`.
2. On a Mac with Xcode installed, open `ExpenseTracker/ExpenseTracker.xcodeproj`.
3. Select an iPhone simulator (iOS 15 or later) and press Run.
4. No third-party packages, API keys, or network connection are required.

## Features
- Overview: total spending, transaction count, and recent expenses in a scroll view.
- Add Expense: validates an expense name and positive amount; captures category and date.
- History: displays saved expenses and supports swipe-to-delete rows.
- Data persistence: expenses are encoded as Codable data and saved in UserDefaults.
- Gesture interaction: swipe left on the Overview screen to move to History.

## Notes
The app uses the device's current currency formatting. Data is stored locally on the simulator/device. The assignment asks for the Xcode project archive; the accompanying PDF is a project description, not a replacement for the ZIP.
