// lib/screens/profile/widgets/trip_history_item.dart
// import 'package:desh_explorer/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class TripHistoryItem extends StatelessWidget {
  final String destination;
  final String date;
  final String image;
  final String status;

  const TripHistoryItem({
    super.key,
    required this.destination,
    required this.date,
    required this.image,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final isCompleted = status == 'Completed';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 60,
          height: 60,
          color: Colors.grey.shade200,
          child: const Icon(Icons.image, size: 30, color: Colors.grey),
        ),
      ),
      title: Text(
        destination,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(date),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isCompleted ? Colors.green.shade50 : Colors.orange.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          status,
          style: TextStyle(
            fontSize: 10,
            color: isCompleted ? Colors.green.shade700 : Colors.orange.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}