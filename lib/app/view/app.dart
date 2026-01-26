import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:store_app/l10n/arb/app_localizations.dart';
import 'package:store_app/pages/login_page.dart';
import 'package:store_app/product_store/home_view.dart';
import 'package:store_app/widgets/style.dart';

class App extends StatelessWidget {
  const App({super.key});

  Widget get startPage {
    final user = FirebaseAuth.instance.currentUser;
    return user == null ? const LoginPage() : const HomeView();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Firebase.initializeApp(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }
        if (snapshot.hasError) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(child: Text('Firebase init failed')),
            ),
          );
        }
        return MaterialApp(
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: Styles.lightScheme(),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: Styles.darkScheme(),
          ),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: startPage,
          debugShowCheckedModeBanner: false,
          routes: {
            '/loginroute': (context) => const LoginPage(),
            '/homeroute': (context) => const HomeView(),
          },
        );
      },
    );
  }
}
