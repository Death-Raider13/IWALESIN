# IWALESIN Co-operative Society App

A comprehensive Flutter mobile application for managing co-operative society operations including savings, loans, shares, and member transactions.

## Features

### 1. **Authentication**
- Beautiful animated login screen with logo fade-in effect
- Login using Card Number or Phone Number
- Secure password authentication
- Form validation

### 2. **Dashboard**
- Member profile card with photo, name, and card number
- Quick overview of all financial activities
- Summary cards for:
  - Total Savings
  - Total Shares
  - Active Loans
  - Loan Remaining Balance
- Loan repayment progress tracker
- Quick action buttons for common tasks

### 3. **Savings Section**
- View total savings with breakdown
- Multiple savings types:
  - Regular Savings
  - Special Savings
  - Target Savings
- Recent savings transactions
- Add new savings functionality

### 4. **Loans Section**
- Active loan details
- Loan repayment progress
- Repayment schedule with due dates
- Payment history
- Make loan repayment functionality

### 5. **Shares Section**
- Total shares owned
- Share statistics and dividend earnings
- Purchase history
- Buy new shares functionality
- Information about share benefits

### 6. **Transaction History**
- Complete transaction history
- Filter by type (Savings, Loans, Shares, Repayments)
- Detailed transaction information
- Status indicators

### 7. **Announcements**
- View all cooperative announcements
- Important announcements highlighted
- Date-stamped notifications
- AGM notices, policy updates, etc.

### 8. **Profile Card**
- Member name display
- Card number
- Profile picture support
- Displayed prominently on dashboard

## Installation

### Prerequisites
- Flutter SDK (3.10.8 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Setup Steps

1. **Clone the repository**
   ```bash
   cd iwalesin
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add your logo**
   - Place your cooperative logo as `logo.png` in the `assets/` directory
   - Recommended size: 512x512 pixels (PNG with transparent background)

4. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
iwalesin/
├── lib/
│   ├── auth/
│   │   └── login_screen.dart          # Authentication screen
│   ├── core/
│   │   ├── app_colors.dart            # Color constants
│   │   ├── constants.dart             # App constants
│   │   └── theme.dart                 # Theme configuration
│   ├── dashboard/
│   │   └── dashboard_screen.dart      # Main dashboard
│   ├── savings/
│   │   └── savings_screen.dart        # Savings management
│   ├── loans/
│   │   └── loans_screen.dart          # Loans management
│   ├── screens/
│   │   ├── shares_screen.dart         # Shares management
│   │   ├── transactions_screen.dart   # Transaction history
│   │   └── announcements_screen.dart  # Announcements
│   ├── widgets/
│   │   ├── profile_card.dart          # Profile card widget
│   │   └── summary_card.dart          # Summary card widget
│   ├── models/
│   │   ├── user_model.dart            # User data model
│   │   ├── transaction_model.dart     # Transaction model
│   │   └── announcement_model.dart    # Announcement model
│   └── main.dart                      # App entry point
├── assets/
│   ├── images/                        # Image assets
│   └── logo.png                       # App logo (add yours)
└── pubspec.yaml                       # Dependencies

```

## Dependencies

- **flutter**: SDK
- **cupertino_icons**: iOS style icons
- **intl**: Date formatting and internationalization

## Color Scheme

- **Primary**: Green (#2E7D32)
- **Primary Dark**: Dark Green (#1B5E20)
- **Success**: Green (#4CAF50)
- **Error**: Red (#F44336)
- **Warning**: Orange (#FF9800)
- **Info**: Blue (#2196F3)

## Usage

### Login
1. Launch the app
2. Wait for the logo animation
3. Enter your Card Number or Phone Number
4. Enter your password
5. Tap "Login"

### Dashboard Navigation
- Use the bottom navigation bar to switch between sections
- Tap quick action cards for common tasks
- View notifications via the bell icon

### Making Transactions
- Navigate to the relevant section (Savings/Loans/Shares)
- Tap the floating action button
- Fill in the required information
- Confirm the transaction

## Customization

### Adding Your Logo
Replace the placeholder icon in `login_screen.dart` with your logo:
```dart
Image.asset(
  'assets/logo.png',
  width: 120,
  height: 120,
)
```

### Changing Colors
Edit `lib/core/app_colors.dart` to customize the color scheme.

### Adding Profile Pictures
Place member photos in `assets/images/` and reference them in the ProfileCard widget.

## Future Enhancements

- [ ] Backend API integration
- [ ] Push notifications
- [ ] Biometric authentication
- [ ] PDF statement generation
- [ ] In-app messaging
- [ ] Payment gateway integration
- [ ] Multi-language support
- [ ] Dark mode

## Contributing

This is a private cooperative application. For modifications or issues, contact the development team.

## License

Proprietary - IWALESIN Co-operative Society

## Support

For technical support or feature requests, contact:
- Email: support@iwalesin.coop
- Phone: [Your Contact Number]

---

**Version**: 1.0.0  
**Last Updated**: February 2026
