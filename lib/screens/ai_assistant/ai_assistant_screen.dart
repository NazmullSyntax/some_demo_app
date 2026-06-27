import 'package:desh_explorer/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AITravelAssistantScreen extends StatelessWidget {
  const AITravelAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Assistant')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.auto_awesome, size: 56, color: AppTheme.primaryColor),
              const SizedBox(height: 16),
              const Text(
                'AI travel assistant is ready.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              const Text(
                'This screen has been simplified so the app can run smoothly.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
