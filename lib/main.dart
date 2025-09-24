import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/screens/splash_screen/splash_screen.dart.dart';
import 'package:provider/provider.dart';
import 'package:glaubetech_test_app/screens/login_screen/login_screen.dart';
import 'package:glaubetech_test_app/providers/auth_provider.dart';
import 'package:glaubetech_test_app/providers/photo_provider.dart';
import 'package:glaubetech_test_app/providers/country_provider.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => PhotoProvider()),
        ChangeNotifierProvider(create: (_) => CountryProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          brightness: Brightness.light,
          useMaterial3: true,
          primaryColor: ColorClass.indigo500,
          scaffoldBackgroundColor: ColorClass.white,
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true,
          primaryColor: ColorClass.indigo500,
          scaffoldBackgroundColor: ColorClass.bgDark1,
        ),
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}
