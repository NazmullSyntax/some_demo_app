// lib/core/providers/app_providers.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';
import 'package:desh_explorer/screens/auth/splash_screen.dart';
import 'package:desh_explorer/screens/auth/onboarding_screen.dart';
import 'package:desh_explorer/screens/auth/login_screen.dart';
import 'package:desh_explorer/screens/auth/register_screen.dart';
import 'package:desh_explorer/screens/auth/forgot_password_screen.dart';
import 'package:desh_explorer/screens/home/home_screen.dart';
import 'package:desh_explorer/screens/destinations/explore_screen.dart';
import 'package:desh_explorer/screens/destinations/destination_detail_screen.dart';
import 'package:desh_explorer/screens/trip_planner/trip_planner_screen.dart';
import 'package:desh_explorer/screens/trip_planner/trip_summary_screen.dart';
import 'package:desh_explorer/screens/hotels/hotel_booking_screen.dart';
import 'package:desh_explorer/screens/hotels/hotel_detail_screen.dart';
import 'package:desh_explorer/screens/maps/maps_screen.dart';
import 'package:desh_explorer/screens/ai_assistant/ai_assistant_screen.dart';
import 'package:desh_explorer/screens/safety/emergency_screen.dart';
import 'package:desh_explorer/screens/travel_diary/travel_diary_screen.dart';
import 'package:desh_explorer/screens/favorites/favorites_screen.dart';
import 'package:desh_explorer/screens/profile/profile_screen.dart';
import 'package:desh_explorer/screens/profile/settings_screen.dart';

// SharedPreferences provider
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences not initialized');
});

// Theme provider
final themeModeProvider = StateProvider<ThemeMode>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  final themeMode = prefs.getString('theme_mode') ?? 'light';
  return themeMode == 'dark' ? ThemeMode.dark : ThemeMode.light;
});

// Router provider
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/explore',
        builder: (context, state) => const ExploreScreen(),
      ),
      GoRoute(
        path: '/destination/:id',
        builder: (context, state) => DestinationDetailScreen(
          destinationId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/trip-planner',
        builder: (context, state) => const TripPlannerScreen(),
      ),
      GoRoute(
        path: '/trip-summary',
        builder: (context, state) => const TripSummaryScreen(),
      ),
      GoRoute(
        path: '/hotels',
        builder: (context, state) => const HotelBookingScreen(),
      ),
      GoRoute(
        path: '/hotel/:id',
        builder: (context, state) => HotelDetailScreen(
          hotelId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/maps',
        builder: (context, state) => const MapsScreen(),
      ),
      GoRoute(
        path: '/ai-assistant',
        builder: (context, state) => const AITravelAssistantScreen(),
      ),
      GoRoute(
        path: '/emergency',
        builder: (context, state) => EmergencyScreen(),
      ),
      GoRoute(
        path: '/travel-diary',
        builder: (context, state) => const TravelDiaryScreen(),
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});