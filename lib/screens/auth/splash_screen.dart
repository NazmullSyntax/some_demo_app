// lib/screens/auth/splash_screen.dart
import 'package:desh_explorer/core/providers/auth_provider.dart';
import 'package:desh_explorer/core/widgets/animations/fade_in_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    
    final authState = ref.read(authStateProvider);
    
    if (authState.isAuthenticated) {
      if (mounted) {
        context.go('/home');
      }
    } else {
      if (mounted) {
        context.go('/onboarding');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0F9D58),
              const Color(0xFF0F9D58).withOpacity(0.7),
              const Color(0xFF2196F3).withOpacity(0.3),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FadeInAnimation(
                delay: 0.5,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Icon(
                      Icons.airplane_ticket,
                      size: 60,
                      color: Color(0xFF0F9D58),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FadeInAnimation(
                delay: 0.8,
                child: const Text(
                  'DeshExplorer',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              FadeInAnimation(
                delay: 1.1,
                child: const Text(
                  'Smart Travel Guide & Trip Planner',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Lottie.asset(
                'assets/animations/travel_loading.json',
                width: 150,
                height: 150,
              ),
            ],
          ),
        ),
      ),
    );
  }
}