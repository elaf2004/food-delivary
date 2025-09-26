import 'package:flutter/material.dart';

/// عنصر طعام قادم من الـ API (/api/restaurants/menu)
class FoodItem {
  final int id;
  final int? categoryId;
  final String title;
  final String? description;
  final String? image;       // imageUrl من السيرفر
  final double price;        // بالسيرفر: BigDecimal -> num/double
  final bool isAvailable;
  final String? categoryName;

  const FoodItem({
    required this.id,
    required this.title,
    required this.price,
    this.categoryId,
    this.description,
    this.image,
    this.isAvailable = true,
    this.categoryName,
  });

  factory FoodItem.fromJson(Map<String, dynamic> j) {
    final priceVal = j['price'];
    final p = priceVal is num
        ? priceVal.toDouble()
        : double.tryParse(priceVal?.toString() ?? '0') ?? 0.0;

    return FoodItem(
      id: (j['id'] as num).toInt(),
      categoryId: (j['categoryId'] as num?)?.toInt(),
      title: (j['name'] ?? j['title'] ?? '').toString(),
      description: j['description']?.toString(),
      image: (j['imageUrl'] ?? j['image'])?.toString(),
      price: p,
      isAvailable: (j['isAvailable'] ?? j['available'] ?? true) == true,
      categoryName: j['categoryName']?.toString(),
    );
  }
}

/// موديل بسيط لفلاتر التصنيفات بالواجهة (اختياري/محلي)
class CategoryUi {
  final String title;
  final IconData icon;
  const CategoryUi(this.title, this.icon);
}
