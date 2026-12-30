import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'bottom_nav_pages/home_page.dart';
import 'bottom_nav_pages/explore_page.dart';
import 'bottom_nav_pages/wishlist_page.dart';
import 'bottom_nav_pages/cart_page.dart';
import 'bottom_nav_pages/profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  void goHome() {
    setState(() {
      selectedIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      ExplorePage(onBack: goHome),
      WishlistPage(onBack: goHome),
      CartPage(onBack: goHome),
      ProfilePage(onBack: goHome),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,

      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,

        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.price,
        unselectedItemColor: AppColors.muted,

        selectedFontSize: 10,
        unselectedFontSize: 10,
        showUnselectedLabels: true,
        iconSize: 23,
        elevation: 2,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: [
          navigationItem(Icons.home_outlined, 'Home'),
          navigationItem(Icons.grid_view_outlined, 'Explore'),
          navigationItem(Icons.favorite_border, 'Wishlist'),
          navigationItem(Icons.shopping_cart_outlined, 'Cart'),
          navigationItem(Icons.person_outline, 'Profile'),
        ],
      ),
    );
  }

  BottomNavigationBarItem navigationItem(
    IconData icon,
    String label,
  ) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon),
      ),

      activeIcon: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.price),
      ),

      label: label,
    );
  }
}