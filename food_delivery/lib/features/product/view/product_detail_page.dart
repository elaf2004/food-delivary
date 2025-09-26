import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery/features/home/data/model.dart';
import 'package:food_delivery/features/home/data/repo_home.dart';
import 'package:food_delivery/features/home/widget/food_card.dart';
import 'package:food_delivery/features/product/bloc/product_detail_bloc.dart';

class ProductDetailPage extends StatelessWidget {
  final FoodItem item;
  const ProductDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductDetailBloc(repo: RepoHome(), item: item),
      child: const _ProductDetailView(),
    );
  }
}

class _ProductDetailView extends StatelessWidget {
  const _ProductDetailView();

  String _money(double v) {
    final s = v.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final revIndex = s.length - i;
      buf.write(s[i]);
      if (revIndex > 1 && revIndex % 3 == 1) buf.write(',');
    }
    return '\$ $buf';
  }

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF8A00);

    return BlocConsumer<ProductDetailBloc, ProductDetailState>(
      listenWhen: (p, c) => p.lastAddedTick != c.lastAddedTick,
      listener: (ctx, state) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(content: Text('${state.item.title} added to cart')),
        );
      },
      builder: (context, state) {
        final item = state.item;
        final total = (item.price) * state.qty;

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            bottom: false,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Stack(
                    children: [
                      // صورة المنتج
                      AspectRatio(
                        aspectRatio: 4 / 3,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(24),
                            bottomRight: Radius.circular(24),
                          ),
                          child: Image.asset(
                            'assets/images/image34.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // شريط علوي (رجوع + مفضلة)
                      Positioned(
                        top: 12,
                        left: 12,
                        right: 12,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _circleBtn(
                              icon: Icons.arrow_back_ios_new_rounded,
                              onTap: () => Navigator.pop(context),
                            ),
                            _circleBtn(
                              icon: state.isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              onTap: () => context
                                  .read<ProductDetailBloc>()
                                  .add(const ToggleFavorite()),
                            ),
                          ],
                        ),
                      ),
                      // شارة "About this menu" (شكل بسيط)
                      Positioned(
                        bottom: 8,
                        left: 16,
                        right: 16,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.9),
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: const Text(
                              'About This Menu',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // العنوان + السعر + ميتاداتا
                SliverToBoxAdapter(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 8),
                        Text(
                          _money(item.price),
                          style: const TextStyle(
                            color: orange,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _metaRow(item),
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 8),

                        const Text('Description',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        Text(
                          item.description ??
                              'Burger With Meat is a typical food from our restaurant that is much in demand by many people, this is very recommended for you.',
                          style: const TextStyle(color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ),

                // Recommended
                SliverToBoxAdapter(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        const Text('Recommended For You',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w700)),
                        const Spacer(),
                        TextButton(
                            onPressed: () {},
                            child: const Text('See All')),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 190,
                    child: state.recLoading
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.separated(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            scrollDirection: Axis.horizontal,
                            itemCount: state.recommended.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 12),
                            itemBuilder: (ctx, i) {
                              final it = state.recommended[i];
                              return SizedBox(
                                width: 160,
                                child: FoodCard(item: it),
                              );
                            },
                          ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 96)),
              ],
            ),
          ),

          // شريط سفلي: عدّاد + إضافة للسلة
          bottomNavigationBar: SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 10,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _QtyStepper(
                    qty: state.qty,
                    onMinus: () =>
                        context.read<ProductDetailBloc>().add(const DecreaseQty()),
                    onPlus: () =>
                        context.read<ProductDetailBloc>().add(const IncreaseQty()),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.shopping_bag_outlined),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: orange,
                          foregroundColor: Colors.white,
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () => context
                            .read<ProductDetailBloc>()
                            .add(const AddToCart()),
                        label: Text('Add to Cart  •  ${_money(total)}'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _metaRow(FoodItem item) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          const Icon(Icons.local_atm_outlined, size: 18, color: Colors.orange),
          const SizedBox(width: 6),
          const Text('Free Delivery'),
          const Spacer(),
          const Icon(Icons.timer_outlined, size: 18, color: Colors.orange),
          const SizedBox(width: 6),
          Text(item.categoryName ?? '20 - 30'),
          const Spacer(),
          const Icon(Icons.star, size: 18, color: Colors.amber),
          const SizedBox(width: 6),
          Text(item.title),
        ],
      ),
    );
  }
}

class _QtyStepper extends StatelessWidget {
  final int qty;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  const _QtyStepper({
    required this.qty,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAEAEA)),
        color: Colors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(onPressed: onMinus, icon: const Icon(Icons.remove)),
          Text('$qty', style: const TextStyle(fontWeight: FontWeight.w700)),
          IconButton(onPressed: onPlus, icon: const Icon(Icons.add)),
        ],
      ),
    );
  }
}

Widget _circleBtn({required IconData icon, required VoidCallback onTap}) {
  return Material(
    color: Colors.white.withOpacity(.95),
    shape: const CircleBorder(),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Icon(icon, size: 20, color: Colors.black87),
      ),
    ),
  );
}
