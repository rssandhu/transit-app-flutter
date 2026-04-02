import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'ui/screens/onboarding_screen.dart';
import 'ui/screens/login_screen.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/plan_trip_screen.dart';
import 'ui/screens/route_details_screen.dart';
import 'ui/screens/in_trip_screen.dart';

class SmartTransitApp extends StatelessWidget {
  const SmartTransitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Transit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: OnboardingScreen.routeName,
      routes: {
        OnboardingScreen.routeName: (_) => const OnboardingScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        HomeScreen.routeName: (_) => const HomeScreen(),
        PlanTripScreen.routeName: (_) => const PlanTripScreen(),
        RouteDetailsScreen.routeName: (_) => const RouteDetailsScreen(),
        InTripScreen.routeName: (_) => const InTripScreen(),
      },
    );
  }
}