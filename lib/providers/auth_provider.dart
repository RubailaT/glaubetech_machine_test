import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/utils/shared_utils.dart';
import 'package:glaubetech_test_app/constants/shared_prefs_keys.dart';
import 'package:glaubetech_test_app/screens/bottom_navigation_screen/bottom_navigtaion_screen.dart.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class AuthProvider with ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isLoading = false;
  bool isLoggedIn = false;
  String userEmail = '';
  String userName = '';

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  Future<void> checkLoginStatus() async {
    isLoggedIn = await SharedUtils.getBoolean(SharedPrefsKeys.isLoggedIn);
    userEmail = await SharedUtils.getString(SharedPrefsKeys.userEmail);
    userName = await SharedUtils.getString(SharedPrefsKeys.userName);
    notifyListeners();
  }

  Future<void> handleLogin(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    isLoading = true;
    notifyListeners();

    try {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();

      if (email == 'admin@gmail.com' && password == '123456478') {
        isLoggedIn = true;
        userEmail = email;
        userName = 'Admin User';

        await SharedUtils.setBoolean(SharedPrefsKeys.isLoggedIn, true);
        await SharedUtils.setString(SharedPrefsKeys.userEmail, userEmail);
        await SharedUtils.setString(SharedPrefsKeys.userName, userName);

        AppUtils.showToast(context, 'Welcome!', 'Login successful', true);
        AppUtils.navigateTo(context, const BottomNavigationScreen());
      } else {
        AppUtils.showToast(
          context,
          'Login Failed',
          'Invalid email or password',
          false,
        );
      }
    } catch (e) {
      AppUtils.showToast(
        context,
        'Error',
        'Something went wrong. Please try again.',
        false,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    isLoggedIn = false;
    userEmail = '';
    userName = '';

    await SharedUtils.setBoolean(SharedPrefsKeys.isLoggedIn, false);
    await SharedUtils.setString(SharedPrefsKeys.userEmail, '');
    await SharedUtils.setString(SharedPrefsKeys.userName, '');

    notifyListeners();
  }
}
