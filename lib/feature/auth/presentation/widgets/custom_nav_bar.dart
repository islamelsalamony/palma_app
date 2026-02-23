import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/favorite/presentation/favorite_screen.dart';
import 'package:palma_store/feature/auth/presentation/screens/profile_page.dart';
import 'package:palma_store/feature/cart/presentation/screens/check_out_screen.dart';
import 'package:palma_store/feature/home/presentation/screens/home_page.dart';
import 'package:palma_store/feature/home/presentation/screens/search_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  // 1. القائمة لازم تكون جوه الـ State class هنا
  final List<Widget> _pages = [
    const Center(child: HomePage()),
    const Center(child: SearchScreen()),

    const Center(child: FavoriteScreen()),
    const Center(child: CheckoutScreen()),
    const Center(child: ProfilePage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      extendBody: true,
      // هنا الـ _pages بقت مسموعة أهي
      body: _pages[_selectedIndex],
      bottomNavigationBar: _buildCustomNavBar(),
    );
  }

  // 2. الـ Widget بتاع الـ Bar

  Widget _buildCustomNavBar() {
    return Container(
      margin: const EdgeInsets.only(bottom: 30, left: 20, right: 20),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavItem(0, Icons.home_filled),
          _buildNavItem(1, Icons.search),
          _buildNavItem(2, Icons.favorite),
          _buildNavItem(3, Icons.shopping_cart),
          _buildNavItem(4, Icons.person_rounded),
        ],
      ),
    );
  }

  // 3. الـ Widget بتاع الأيقونة

  Widget _buildNavItem(int index, IconData icon) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryoffwhite
              : AppColors.primaryGreen,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: isSelected ? 28 : 24,
          color: isSelected ? Colors.black : AppColors.primaryoffwhite,
        ),
      ),
    );
  }
} // تأكد إن القوس ده هو آخر حاجة في الملف
