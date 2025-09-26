import 'package:flutter/material.dart';
import 'package:food_delivery/features/home/data/model.dart';
import 'package:food_delivery/features/product/view/product_detail_page.dart';

class FoodCard extends StatelessWidget {
  final FoodItem item;
  const FoodCard({super.key, required this.item});

  String _money(double v) {
    // تنسيق بسيط: 17230 -> 17,230
    final s = v.toInt().toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final revIndex = s.length - i;
      buf.write(s[i]);
      if (revIndex > 1 && revIndex % 3 == 1) buf.write(',');
    }
    return '\$ ${buf.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF8A00);
    final img = item.image;

    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(
          builder: (context) => ProductDetailPage(item: item),
        ));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(112, 0, 0, 0).withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            // صورة + زر مفضلة
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(18),
                      ),
                      child: img == null || img.isEmpty
                          ? const Image(
                              image: AssetImage('assets/images/image34.png'),
                              fit: BoxFit.cover,
                            )
                          : Image.network(
                              img,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Image(
                                image: AssetImage('assets/images/image34.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    top: 10,
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.favorite_border),
                        splashRadius: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
      
            // نصوص
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  if (item.categoryName != null) ...[
                    Text(
                      item.categoryName!,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                  ],
                  Text(
                    _money(item.price),
                    style: const TextStyle(
                      color: orange,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
