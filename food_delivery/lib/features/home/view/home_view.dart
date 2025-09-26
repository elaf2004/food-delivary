import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery/features/cart/view/cart_view.dart';
import 'package:food_delivery/features/chat/view/chat_view.dart';
import 'package:food_delivery/features/home/bloc/home_bloc.dart';
import 'package:food_delivery/features/home/view/notification_page.dart';
import 'package:food_delivery/features/home/widget/category_chip.dart';
import 'package:food_delivery/features/home/widget/food_card.dart';
import 'package:food_delivery/features/home/widget/top_circle_btn.dart';
import 'package:food_delivery/features/profile/view/profile_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // -1 = لا شيء مُختار (See All)
  int _selectedCategoryIndex = -1;
  int _tab = 0;
  final categories = const [
    CategoryUi('Burgers', Icons.lunch_dining),
    CategoryUi('Drinks', Icons.local_drink_outlined),
    CategoryUi('Desserts', Icons.cake_outlined),
    CategoryUi('Pizza', Icons.local_pizza_outlined),
    CategoryUi('Sushi', Icons.rice_bowl_outlined),
  ];
  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF8A00);
    return BlocProvider(
      create: (_) => HomeBloc()..add(const HomeStarted()),
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
          selectedItemColor: orange,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              label: 'cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              label: 'chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
        body: IndexedStack(
          index: _tab,
          children: [
            _buildHomeContent(orange), // Home
            const CartView(), // Cart            const ProfileSettingsPage(), // Profile
            const ChatListPage(), // Chat
            const ProfileSettingsPage(), // Profile
          ],
        ),
      ),
    );
  }

  Widget _buildHomeContent(Color orange) {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: 340,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const Image(
                image: AssetImage('assets/images/image34.png'),
                fit: BoxFit.cover,
              ),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black54,
                      Colors.black87,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              return RefreshIndicator(
                onRefresh: () async =>
                    context.read<HomeBloc>().add(const HomeRefresh()),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _TopBar(),
                      const _HeroTitle(),
                      const SizedBox(height: 160),

                      // العنوان + See All
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            const Text(
                              'Find by Category',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () {
                                setState(() => _selectedCategoryIndex = -1);
                                context.read<HomeBloc>().add(
                                  const HomeSelectCategory(category: null),
                                );
                              },
                              child: const Text('See All'),
                            ),
                          ],
                        ),
                      ),

                      // الشريط الأفقي للتصنيفات
                      SizedBox(
                        height: 88,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length,
                          separatorBuilder: (context, i) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, i) {
                            final c = categories[i];
                            final selected = i == _selectedCategoryIndex;
                            return GestureDetector(
                              onTap: () {
                                setState(() => _selectedCategoryIndex = i);
                                context.read<HomeBloc>().add(
                                  HomeSelectCategory(category: c.title),
                                );
                              },
                              child: CategoryChip(
                                title: c.title,
                                icon: c.icon,
                                selected: selected,
                                color: selected ? orange : Colors.white,
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 12),

                      // المحتوى حسب حالة البلوك
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Builder(
                          builder: (_) {
                            if (state is HomeLoading || state is HomeInitial) {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(24),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            } else if (state is HomeError) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Text(
                                    'Error: ${state.message}',
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                ),
                              );
                            } else if (state is HomeEmpty) {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(24),
                                  child: Text('No items found.'),
                                ),
                              );
                            } else if (state is HomeData) {
                              final items = state.visible;
                              return Stack(
                                children: [
                                  GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          mainAxisSpacing: 12,
                                          crossAxisSpacing: 12,
                                          childAspectRatio: 0.68,
                                        ),
                                    itemCount: items.length,
                                    itemBuilder: (context, i) =>
                                        FoodCard(item: items[i]),
                                  ),
                                  if (state.refreshing)
                                    const Positioned(
                                      left: 0,
                                      right: 0,
                                      top: 0,
                                      child: LinearProgressIndicator(
                                        minHeight: 2,
                                      ),
                                    ),
                                ],
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Location',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: Colors.white,
                      size: 18,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'New York City',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const TopCircleBtn(icon: Icons.search),
          const SizedBox(width: 8),
          TopCircleBtn(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationPage()),
              );
            },
            icon: Icons.notification_add_outlined,
          ),
        ],
      ),
    );
  }
}

class _HeroTitle extends StatelessWidget {
  const _HeroTitle();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Text(
        'Provide the best\nfood for you',
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          height: 1.2,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class CategoryUi {
  final String title;
  final IconData icon;
  const CategoryUi(this.title, this.icon);
}
