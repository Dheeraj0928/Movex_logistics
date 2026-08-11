import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
import 'screens/signup_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/create_password_screen.dart';
import 'screens/profile_setup_screen.dart';
import 'screens/no_internet_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BhartmoveX LOGISTICS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SignUpScreen(),
        '/otp': (context) => const OTPScreen(),
        '/create-password': (context) => const CreatePasswordScreen(),
        '/profile-setup': (context) => const ProfileSetupScreen(),
        '/no-internet': (context) => const NoInternetScreen(),
      },
    );
  }
}

