import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final Color color;
  const CategoryChip({
    super.key,
    required this.title,
    required this.icon,
    required this.selected,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final bg = selected ? color.withOpacity(0.15) : Colors.white;
    final border = selected ? color : const Color(0xFFEAEAEA);
    final fg = selected ? color : Colors.black87;

    return Container(
      width: 84,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 22, color: fg),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: fg)),
        ],
      ),
    );
  }
}
