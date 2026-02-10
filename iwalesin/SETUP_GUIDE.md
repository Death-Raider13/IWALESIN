# Quick Setup Guide - IWALESIN Co-operative App

## Step 1: Install Dependencies

Open your terminal in the `iwalesin` folder and run:

```bash
flutter pub get
```

## Step 2: Add Your Logo

1. Create or obtain your cooperative's logo (PNG format recommended)
2. Save it as `logo.png` in the `iwalesin/assets/` folder
3. Recommended size: 512x512 pixels with transparent background

If you don't have a logo yet, the app will display a default icon.

## Step 3: Run the App

### On Android Emulator/Device:
```bash
flutter run
```

### On iOS Simulator (Mac only):
```bash
flutter run -d ios
```

### On Chrome (for testing):
```bash
flutter run -d chrome
```

## Step 4: Test the App

### Login Credentials (Demo)
- **Card Number/Phone**: Any text (e.g., "COOP-2024-0234" or "08012345678")
- **Password**: Any password (minimum 6 characters)

The app currently uses demo data. You'll need to integrate with your backend API for production use.

## App Features Overview

### 1. Login Screen
- Animated logo fade-in
- Card number or phone number login
- Password authentication

### 2. Dashboard
- Profile card with member info
- Financial overview cards
- Loan repayment progress
- Quick action buttons

### 3. Savings
- View total savings
- Savings breakdown by type
- Add new savings
- Transaction history

### 4. Loans
- Active loan details
- Repayment schedule
- Make payments
- Payment history

### 5. Shares
- Total shares owned
- Dividend information
- Buy new shares
- Purchase history

### 6. Transactions
- Complete transaction history
- Filter by type
- Detailed transaction info

### 7. Announcements
- View all announcements
- Important notices highlighted
- Date-stamped updates

## Customization Tips

### Change App Colors
Edit `lib/core/app_colors.dart`:
```dart
static const primary = Color(0xFF2E7D32); // Your color here
```

### Update App Name
Edit `pubspec.yaml`:
```yaml
name: your_coop_name
description: "Your cooperative description"
```

### Add Member Profile Pictures
1. Place images in `assets/images/`
2. Update the ProfileCard widget with the image path

## Common Issues

### Issue: "Assets not found"
**Solution**: Run `flutter pub get` and restart the app

### Issue: "Build failed"
**Solution**: 
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: "Logo not showing"
**Solution**: 
1. Ensure logo.png is in `assets/` folder
2. Check `pubspec.yaml` has the assets section uncommented
3. Run `flutter pub get`

## Next Steps

1. **Backend Integration**: Connect to your API endpoints
2. **Authentication**: Implement real authentication
3. **Data Management**: Use state management (Provider, Riverpod, or Bloc)
4. **Local Storage**: Add secure storage for user data
5. **Testing**: Add unit and widget tests

## Need Help?

- Check Flutter documentation: https://docs.flutter.dev
- Review the main README.md for detailed information
- Contact your development team

## Production Checklist

Before deploying to production:

- [ ] Replace demo data with real API calls
- [ ] Implement secure authentication
- [ ] Add error handling
- [ ] Set up analytics
- [ ] Configure push notifications
- [ ] Test on multiple devices
- [ ] Add loading states
- [ ] Implement offline support
- [ ] Security audit
- [ ] Performance optimization

---

**Happy Coding!** 🚀
