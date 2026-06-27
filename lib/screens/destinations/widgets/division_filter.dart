// lib/screens/destinations/widgets/division_filter.dart
import 'package:desh_explorer/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class DivisionFilter extends StatelessWidget {
  final String selectedDivision;
  final Function(String) onDivisionSelected;

  DivisionFilter({
    super.key,
    required this.selectedDivision,
    required this.onDivisionSelected,
  });

  final List<String> divisions = [
    'All',
    'Dhaka',
    'Chittagong',
    'Rajshahi',
    'Khulna',
    'Barishal',
    'Sylhet',
    'Rangpur',
    'Mymensingh',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: divisions.length,
        itemBuilder: (context, index) {
          final division = divisions[index];
          final isSelected = selectedDivision == division;
          
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(division),
              selected: isSelected,
              onSelected: (selected) {
                onDivisionSelected(selected ? division : 'All');
              },
              selectedColor: AppTheme.primaryColor.withOpacity(0.2),
              checkmarkColor: AppTheme.primaryColor,
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          );
        },
      ),
    );
  }
}