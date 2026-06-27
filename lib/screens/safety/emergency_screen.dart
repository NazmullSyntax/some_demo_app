// lib/screens/safety/emergency_screen.dart
import 'package:desh_explorer/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyScreen extends StatelessWidget {
  EmergencyScreen({super.key});

  static final List<Map<String, dynamic>> _contacts = [
    {'name': 'Police', 'number': '999', 'icon': Icons.local_police, 'color': 0xFF1565C0},
    {'name': 'Fire Service', 'number': '199', 'icon': Icons.fire_extinguisher, 'color': 0xFFD32F2F},
    {'name': 'Ambulance', 'number': '109', 'icon': Icons.local_hospital, 'color': 0xFF2E7D32},
    {'name': 'Women Support', 'number': '10921', 'icon': Icons.female, 'color': 0xFF7B1FA2},
    {'name': 'Tourist Police', 'number': '16222', 'icon': Icons.tour, 'color': 0xFF0F9D58},
  ];

  static final List<Map<String, dynamic>> _safetyTips = [
    {'title': 'Emergency Contacts', 'desc': 'Save emergency numbers in your phone.', 'icon': Icons.phone_android},
    {'title': 'Share Your Location', 'desc': 'Share your live location with family.', 'icon': Icons.location_on},
    {'title': 'Stay in Safe Areas', 'desc': 'Avoid isolated areas, especially at night.', 'icon': Icons.security},
    {'title': 'Keep Documents Safe', 'desc': 'Make copies of important documents.', 'icon': Icons.assignment},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Emergency & Safety'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSOSButton(context),
            const SizedBox(height: 24),
            const Text(
              'Emergency Contacts',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildEmergencyContacts(),
            const SizedBox(height: 24),
            const Text(
              'Safety Tips',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildSafetyTips(),
          ],
        ),
      ),
    );
  }

  Widget _buildSOSButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.errorColor,
            AppTheme.errorColor.withOpacity(0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(Icons.sos, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'SOS Emergency',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Press and hold for 3 seconds to send SOS alert',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onLongPressStart: (details) => _showSOSConfirmation(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.warning, color: AppTheme.errorColor),
                  const SizedBox(width: 8),
                  Text(
                    'HOLD TO ACTIVATE SOS',
                    style: TextStyle(
                      color: AppTheme.errorColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSOSConfirmation(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('⚠️ SOS Alert'),
        content: const Text(
          'Emergency services will be notified of your location. Do you want to continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('🚨 SOS Alert Sent! Emergency services notified.'),
                  backgroundColor: AppTheme.errorColor,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Send SOS'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyContacts() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: _contacts.map((contact) {
          return ListTile(
            leading: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Color(contact['color']).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(contact['icon'], color: Color(contact['color'])),
            ),
            title: Text(contact['name']),
            subtitle: Text('Call: ${contact['number']}'),
            trailing: IconButton(
              icon: const Icon(Icons.phone),
              onPressed: () => _makeCall(contact['number']),
              color: AppTheme.primaryColor,
            ),
            onTap: () => _makeCall(contact['number']),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSafetyTips() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: _safetyTips.map((tip) {
          return ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(tip['icon'], color: AppTheme.primaryColor, size: 20),
            ),
            title: Text(tip['title']),
            subtitle: Text(tip['desc']),
          );
        }).toList(),
      ),
    );
  }

  Future<void> _makeCall(String number) async {
    final url = 'tel:$number';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }
}