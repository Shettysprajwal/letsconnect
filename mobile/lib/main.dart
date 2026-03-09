import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/firebase_config.dart';
import 'config/app_theme.dart';
import 'core/services/firebase_auth_service.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/phone_login_screen.dart';
import 'presentation/screens/otp_verification_screen.dart';
import 'presentation/screens/profile_setup_screen.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseConfig.initialize();
  runApp(
    MultiProvider(
      providers: [
        Provider<FirebaseAuthService>(
          create: (_) => FirebaseAuthService(),
        ),
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(context.read<FirebaseAuthService>()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LetsConnect',
      theme: AppTheme.getLightTheme(),
      darkTheme: AppTheme.getDarkTheme(),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: const _Router(),
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const PhoneLoginScreen(),
        '/otp': (context) => OtpVerificationScreen(
          phoneNumber: ModalRoute.of(context)?.settings.arguments as String? ?? '',
        ),
        '/profile_setup': (context) => const ProfileSetupScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}

class _Router extends StatelessWidget {
  const _Router();

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        if (authProvider.currentUser == null) {
          return const PhoneLoginScreen();
        } else if (authProvider.userProfile == null) {
          return const ProfileSetupScreen();
        } else {
          return const HomeScreen();
        }
      },
    );
  }
}
