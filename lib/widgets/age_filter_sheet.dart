import 'package:flutter/material.dart';
import 'package:flutter_example/providers/user_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AgeFilterSheet extends StatelessWidget {
  const AgeFilterSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedFilter = context.watch<UserProvider>().selectedAgeFilter;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sort',
              style: GoogleFonts.montserrat(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF000000),
              ),
            ),
            const SizedBox(height: 12),
            FilterOptionTile(
              label: 'All',
              selected: selectedFilter == AgeFilter.all,
              onTap: () {
                context.read<UserProvider>().filterByAge(AgeFilter.all);
                Navigator.pop(context);
              },
            ),
            FilterOptionTile(
              label: 'Age: Elder (Above 60)',
              selected: selectedFilter == AgeFilter.older,
              onTap: () {
                context.read<UserProvider>().filterByAge(AgeFilter.older);
                Navigator.pop(context);
              },
            ),
            FilterOptionTile(
              label: 'Age: Younger (Below 60)',
              selected: selectedFilter == AgeFilter.younger,
              onTap: () {
                context.read<UserProvider>().filterByAge(AgeFilter.younger);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class FilterOptionTile extends StatelessWidget {
  const FilterOptionTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 20,
              color: selected
                  ? const Color(0xFF1782FF)
                  : const Color(0xFF000000).withValues(alpha: 0.45),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.montserrat(
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: const Color(0xFF000000),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
