import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import '../../../../l10n/app_localizations.dart';
import 'core/providers/firebase_provider.dart';
import 'core/providers/language_provider.dart';
import 'core/providers/theme_provider.dart';
import 'core/services/cart_service.dart';
import 'core/services/firebase_auth_service.dart';
import 'core/services/firebase_database_service.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/pages/auth_page.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/onboarding/presentation/pages/onboarding_page.dart';
import 'features/splash/presentation/pages/splash_page.dart';
import 'features/test/presentation/pages/firebase_test_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
        ChangeNotifierProvider(create: (context) => CartService()),
        ChangeNotifierProvider(create: (context) => FirebaseAuthService()),
        ChangeNotifierProvider(create: (context) => FirebaseDatabaseService()),
        ChangeNotifierProxyProvider2<FirebaseAuthService,
            FirebaseDatabaseService, FirebaseProvider>(
          create: (context) => FirebaseProvider(
            authService: context.read<FirebaseAuthService>(),
            databaseService: context.read<FirebaseDatabaseService>(),
          ),
          update: (context, authService, databaseService, previous) =>
              previous ??
              FirebaseProvider(
                authService: authService,
                databaseService: databaseService,
              ),
        ),
      ],
      child: const EcommerceApp(),
    ),
  );
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FirebaseProvider>(
      builder: (context, firebaseProvider, child) {
        // Show splash screen while checking authentication
        if (firebaseProvider.isAuthLoading) {
          return const SplashPage();
        }

        // If user is authenticated, go to home
        if (firebaseProvider.isAuthenticated) {
          return const HomePage();
        }

        // If user is not authenticated, go to auth
        return const AuthPage();
      },
    );
  }
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        return MaterialApp(
          title: 'Ecommerce App',
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: themeProvider.themeMode,
          locale: languageProvider.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en', ''), // English
            Locale('ar', ''), // Arabic
          ],
          home: const AuthWrapper(),
          debugShowCheckedModeBanner: false,
          routes: {
            '/onboarding': (context) => const OnboardingPage(),
            '/auth': (context) => const AuthPage(),
            '/home': (context) => const HomePage(),
            '/test': (context) => const FirebaseTestPage(),
          },
        );
      },
    );
  }
}
