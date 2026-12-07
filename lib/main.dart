
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/details_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/profile_screen.dart';

import 'models/destination_model.dart';
import 'utils/app_colors.dart';

void main() {
  runApp(const WanderlyApp());
}

class WanderlyApp extends StatelessWidget {
  const WanderlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wanderly',

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.teal,
          primary: AppColors.teal,
          secondary: AppColors.orange,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.navy,
          elevation: 0,
          centerTitle: false,
        ),
        fontFamily: 'Roboto',
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),

        '/home': (context) => const HomeScreen(),

        '/details': (context) {
          final destination =
          ModalRoute.of(context)!.settings.arguments
          as Destination;

          return DetailsScreen(
            destination: destination,
          );
        },

        '/favorites': (context) => const FavoritesScreen(),

        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
