# Backend Integration Guide

## 🔌 Connecting Your App to a Backend

This guide will help you integrate your IWALESIN Co-operative app with a backend API.

## 📋 Prerequisites

Before integrating:
- [ ] Backend API is ready and documented
- [ ] API endpoints are defined
- [ ] Authentication mechanism is decided
- [ ] Test environment is available

## 🛠️ Step 1: Add HTTP Package

Add the `http` package to `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  intl: ^0.19.0
  http: ^1.1.0  # Add this line
```

Run:
```bash
flutter pub get
```

## 📁 Step 2: Create API Service

Create `lib/services/api_service.dart`:

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://your-api.com/api';
  static String? _token;

  // Set authentication token
  static void setToken(String token) {
    _token = token;
  }

  // Get headers with authentication
  static Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      if (_token != null) 'Authorization': 'Bearer $_token',
    };
  }

  // Login
  static Future<Map<String, dynamic>> login(
    String identifier,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: _getHeaders(),
      body: jsonEncode({
        'identifier': identifier,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setToken(data['token']);
      return data;
    } else {
      throw Exception('Login failed');
    }
  }

  // Get user profile
  static Future<Map<String, dynamic>> getUserProfile() async {
    final response = await http.get(
      Uri.parse('$baseUrl/user/profile'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load profile');
    }
  }

  // Get savings
  static Future<List<dynamic>> getSavings() async {
    final response = await http.get(
      Uri.parse('$baseUrl/savings'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load savings');
    }
  }

  // Add savings
  static Future<Map<String, dynamic>> addSavings(
    double amount,
    String type,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/savings'),
      headers: _getHeaders(),
      body: jsonEncode({
        'amount': amount,
        'type': type,
      }),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to add savings');
    }
  }

  // Get loans
  static Future<Map<String, dynamic>> getLoans() async {
    final response = await http.get(
      Uri.parse('$baseUrl/loans'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load loans');
    }
  }

  // Make loan repayment
  static Future<Map<String, dynamic>> makeRepayment(
    String loanId,
    double amount,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/loans/$loanId/repay'),
      headers: _getHeaders(),
      body: jsonEncode({
        'amount': amount,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to make repayment');
    }
  }

  // Get shares
  static Future<Map<String, dynamic>> getShares() async {
    final response = await http.get(
      Uri.parse('$baseUrl/shares'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load shares');
    }
  }

  // Buy shares
  static Future<Map<String, dynamic>> buyShares(int units) async {
    final response = await http.post(
      Uri.parse('$baseUrl/shares/buy'),
      headers: _getHeaders(),
      body: jsonEncode({
        'units': units,
      }),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to buy shares');
    }
  }

  // Get transactions
  static Future<List<dynamic>> getTransactions({String? type}) async {
    String url = '$baseUrl/transactions';
    if (type != null) {
      url += '?type=$type';
    }

    final response = await http.get(
      Uri.parse(url),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load transactions');
    }
  }

  // Get announcements
  static Future<List<dynamic>> getAnnouncements() async {
    final response = await http.get(
      Uri.parse('$baseUrl/announcements'),
      headers: _getHeaders(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load announcements');
    }
  }
}
```

## 🔐 Step 3: Update Login Screen

Update `lib/auth/login_screen.dart`:

```dart
// Add import
import '../services/api_service.dart';

// Update _handleLogin method
void _handleLogin() async {
  if (_formKey.currentState!.validate()) {
    setState(() {
      _isLoading = true;
    });

    try {
      // Call API
      final response = await ApiService.login(
        _identifierController.text,
        _passwordController.text,
      );

      if (mounted) {
        // Navigate to dashboard
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
        );
      }
    } catch (e) {
      // Show error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
```

## 📊 Step 4: Add State Management

### Option A: Provider (Recommended for beginners)

Add to `pubspec.yaml`:
```yaml
dependencies:
  provider: ^6.1.1
```

Create `lib/providers/user_provider.dart`:

```dart
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserProvider with ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadUserProfile() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final data = await ApiService.getUserProfile();
      _user = UserModel(
        id: data['id'],
        name: data['name'],
        cardNumber: data['card_number'],
        phoneNumber: data['phone_number'],
        profilePicture: data['profile_picture'],
        totalSavings: data['total_savings'].toDouble(),
        totalShares: data['total_shares'].toDouble(),
        currentLoan: data['current_loan'].toDouble(),
        loanRepaid: data['loan_repaid'].toDouble(),
        loanRemaining: data['loan_remaining'].toDouble(),
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

Update `lib/main.dart`:

```dart
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        // Add more providers as needed
      ],
      child: const MyApp(),
    ),
  );
}
```

Use in widgets:

```dart
// In dashboard
final userProvider = Provider.of<UserProvider>(context);

if (userProvider.isLoading) {
  return CircularProgressIndicator();
}

if (userProvider.user != null) {
  return ProfileCard(
    name: userProvider.user!.name,
    cardNumber: userProvider.user!.cardNumber,
    profilePicture: userProvider.user!.profilePicture,
  );
}
```

## 💾 Step 5: Add Local Storage

Add `shared_preferences` to `pubspec.yaml`:

```yaml
dependencies:
  shared_preferences: ^2.2.2
```

Create `lib/services/storage_service.dart`:

```dart
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  static Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }
}
```

## 🔄 Step 6: Handle Loading States

Create `lib/widgets/loading_widget.dart`:

```dart
import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
      ),
    );
  }
}
```

## ⚠️ Step 7: Error Handling

Create `lib/widgets/error_widget.dart`:

```dart
import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class ErrorDisplay extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorDisplay({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 60,
            color: AppColors.error,
          ),
          SizedBox(height: 16),
          Text(
            'Oops! Something went wrong',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: Text('Retry'),
            ),
          ],
        ],
      ),
    );
  }
}
```

## 🔒 Step 8: Secure Storage (Optional)

For sensitive data, use `flutter_secure_storage`:

```yaml
dependencies:
  flutter_secure_storage: ^9.0.0
```

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage();

  static Future<void> saveToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: 'auth_token');
  }

  static Future<void> deleteToken() async {
    await _storage.delete(key: 'auth_token');
  }
}
```

## 📱 Step 9: Example API Endpoints

Your backend should provide these endpoints:

```
Authentication:
POST   /api/auth/login
POST   /api/auth/logout
POST   /api/auth/forgot-password

User:
GET    /api/user/profile
PUT    /api/user/profile
POST   /api/user/change-password

Savings:
GET    /api/savings
POST   /api/savings
GET    /api/savings/:id

Loans:
GET    /api/loans
GET    /api/loans/:id
POST   /api/loans/:id/repay
GET    /api/loans/:id/schedule

Shares:
GET    /api/shares
POST   /api/shares/buy
GET    /api/shares/history

Transactions:
GET    /api/transactions
GET    /api/transactions/:id

Announcements:
GET    /api/announcements
GET    /api/announcements/:id
```

## 🧪 Step 10: Testing

Create test files:

```dart
// test/api_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:iwalesin/services/api_service.dart';

void main() {
  group('ApiService', () {
    test('login returns token on success', () async {
      // Add your test
    });

    test('getUserProfile returns user data', () async {
      // Add your test
    });
  });
}
```

## 📋 Integration Checklist

- [ ] Add http package
- [ ] Create API service
- [ ] Update login screen
- [ ] Add state management
- [ ] Implement local storage
- [ ] Add loading states
- [ ] Implement error handling
- [ ] Test all endpoints
- [ ] Handle offline mode
- [ ] Add retry logic
- [ ] Implement refresh tokens
- [ ] Add request timeout
- [ ] Log API calls (dev only)
- [ ] Secure sensitive data

## 🚀 Next Steps

1. **Test with Postman**: Test all API endpoints
2. **Mock Data**: Create mock responses for testing
3. **Error Scenarios**: Test error handling
4. **Performance**: Optimize API calls
5. **Security**: Implement proper authentication
6. **Monitoring**: Add analytics and crash reporting

## 📚 Recommended Packages

```yaml
dependencies:
  # HTTP & API
  http: ^1.1.0
  dio: ^5.4.0  # Alternative to http with more features
  
  # State Management
  provider: ^6.1.1
  riverpod: ^2.4.9  # Alternative to provider
  
  # Storage
  shared_preferences: ^2.2.2
  flutter_secure_storage: ^9.0.0
  
  # Utilities
  connectivity_plus: ^5.0.2  # Check internet connection
  cached_network_image: ^3.3.1  # Cache images
  
  # Development
  logger: ^2.0.2  # Better logging
```

## 💡 Tips

1. **Environment Variables**: Use different API URLs for dev/prod
2. **Caching**: Cache responses to reduce API calls
3. **Pagination**: Implement pagination for large lists
4. **Debouncing**: Debounce search inputs
5. **Retry Logic**: Retry failed requests automatically
6. **Offline Support**: Queue actions when offline

---

**Good luck with your backend integration!** 🎉
