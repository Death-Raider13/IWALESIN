# Quick Reference Card

## 🚀 Run Commands

```bash
# Install dependencies
flutter pub get

# Run on device/emulator
flutter run

# Run on specific device
flutter run -d <device-id>

# Build APK (Android)
flutter build apk

# Build iOS
flutter build ios

# Clean build
flutter clean
```

## 📁 File Locations

| Feature | File Path |
|---------|-----------|
| Login | `lib/auth/login_screen.dart` |
| Dashboard | `lib/dashboard/dashboard_screen.dart` |
| Savings | `lib/savings/savings_screen.dart` |
| Loans | `lib/loans/loans_screen.dart` |
| Shares | `lib/screens/shares_screen.dart` |
| Transactions | `lib/screens/transactions_screen.dart` |
| Announcements | `lib/screens/announcements_screen.dart` |
| Colors | `lib/core/app_colors.dart` |
| Profile Card | `lib/widgets/profile_card.dart` |

## 🎨 Color Codes

```dart
Primary:     #2E7D32 (Green)
Success:     #4CAF50 (Light Green)
Error:       #F44336 (Red)
Warning:     #FF9800 (Orange)
Info:        #2196F3 (Blue)
Background:  #F5F5F5 (Light Gray)
```

## 📱 Screen Navigation

```
Bottom Nav Bar:
├─ Index 0: Dashboard
├─ Index 1: Savings
├─ Index 2: Loans
├─ Index 3: Shares
└─ Index 4: Transactions

App Bar:
├─ Notification Icon → Announcements
└─ Settings Icon → Settings (TBD)
```

## 🔑 Demo Login

```
Card Number: COOP-2024-0234
Phone: 08012345678
Password: password123
```

## 📦 Key Widgets

```dart
// Profile Card
ProfileCard(
  name: 'John Doe',
  cardNumber: 'COOP-2024-0234',
  profilePicture: null,
)

// Summary Card
SummaryCard(
  title: 'Total Savings',
  amount: '₦250,000',
  color: AppColors.success,
  icon: Icons.savings,
)
```

## 🛠️ Common Tasks

### Add New Screen
1. Create file in `lib/screens/`
2. Import in dashboard
3. Add to navigation

### Change Theme
Edit `lib/core/app_colors.dart`

### Add Asset
1. Place in `assets/images/`
2. Update `pubspec.yaml`
3. Run `flutter pub get`

### Fix Build Issues
```bash
flutter clean
flutter pub get
flutter run
```

## 📊 Data Models

```dart
// User
UserModel(
  id, name, cardNumber, phoneNumber,
  profilePicture, totalSavings, totalShares,
  currentLoan, loanRepaid, loanRemaining
)

// Transaction
TransactionModel(
  id, type, amount, date,
  description, status
)

// Announcement
AnnouncementModel(
  id, title, content,
  date, isImportant
)
```

## 🎯 Feature Status

| Feature | Status | Location |
|---------|--------|----------|
| Login | ✅ | auth/login_screen.dart |
| Dashboard | ✅ | dashboard/dashboard_screen.dart |
| Savings | ✅ | savings/savings_screen.dart |
| Loans | ✅ | loans/loans_screen.dart |
| Shares | ✅ | screens/shares_screen.dart |
| Transactions | ✅ | screens/transactions_screen.dart |
| Announcements | ✅ | screens/announcements_screen.dart |
| Profile Card | ✅ | widgets/profile_card.dart |

## 🔧 Troubleshooting

| Issue | Solution |
|-------|----------|
| Assets not found | Run `flutter pub get` |
| Build failed | Run `flutter clean` then `flutter pub get` |
| Logo not showing | Check `assets/logo.png` exists |
| Deprecation warnings | Safe to ignore (non-breaking) |

## 📞 Support

- Documentation: See README.md
- Setup: See SETUP_GUIDE.md
- Features: See FEATURES.md
- Summary: See PROJECT_SUMMARY.md

---

**Quick Tip**: Keep this file handy for fast reference! 📌
