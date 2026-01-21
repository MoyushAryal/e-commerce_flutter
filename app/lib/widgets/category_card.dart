import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final VoidCallback onTap;
  final bool isSelected;

  const CategoryCard({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFF1E6FF)
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(35),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF6F35A5)
                      : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Center(
                child: Icon(
                  _getCategoryIcon(name),
                  size: 30,
                  color: isSelected
                      ? const Color(0xFF6F35A5)
                      : const Color(0xFF6C757D),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? const Color(0xFF6F35A5)
                    : const Color(0xFF6C757D),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 't-shirts':
        return Icons.assignment;
      case 'shirts':
        return Icons.checkroom;
      case 'pants':
        return Icons.airline_seat_legroom_reduced;
      case 'jackets':
        return Icons.anchor;
      case 'dresses':
        return Icons.checkroom_outlined;
      case 'sweaters':
        return Icons.thermostat;
      default:
        return Icons.shopping_bag;
    }
  }
}