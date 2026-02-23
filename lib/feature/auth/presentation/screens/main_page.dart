import 'package:flutter/material.dart';
import 'package:palma_store/favorite/presentation/favorite_screen.dart';
import 'package:palma_store/feature/auth/presentation/screens/profile_page.dart';
import 'package:palma_store/feature/auth/presentation/widgets/custom_nav_bar.dart';
import 'package:palma_store/feature/cart/presentation/screens/check_out_screen.dart';
import 'package:palma_store/feature/home/presentation/screens/home_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _State();
}

class _State extends State<MainPage> {
  int currentIndex = 0;
  final pages = [
    TabNavigator(child: HomePage()),
    TabNavigator(child: Text("Explore Page")),
    TabNavigator(child: CheckoutScreen()),
    TabNavigator(child: FavoriteScreen()),
    TabNavigator(child: ProfilePage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const MainWrapper(),
      // appBar: AppBar(
      //   actions: [
      //     IconButton(
      //       onPressed: () {
      //         BlocProvider.of<AppAuthCubit>(context).logout();
      //         Navigator.of(context).pushReplacement(
      //           MaterialPageRoute(builder: (context) => LoginScreen()),
      //         );
      //       },
      //       icon: Icon(
      //         Icons.logout_outlined,
      //         color: AppColors.primary,
      //         size: 30,
      //       ),
      //     ),
      //   ],
      // ),
      // body: IndexedStack(index: currentIndex, children: pages),
      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: currentIndex,
      //   selectedItemColor: AppColors.primaryGreen,
      //   unselectedItemColor: AppColors.primaryText,
      //   onTap: (index) {
      //     setState(() {
      //       currentIndex = index;
      //     });
      //   },
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.shopping_bag_outlined, size: 30),
      //       label: "Shop",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.search_outlined, size: 30),
      //       label: "Explore",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.shopping_cart_checkout_outlined, size: 30),
      //       label: "Cart",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.favorite_outline, size: 30),
      //       label: "Favorite",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.person_2_outlined, size: 30),
      //       label: "Account",
      //     ),
      //   ],
      // ),
    );
  }
}

class TabNavigator extends StatefulWidget {
  final Widget child;

  const TabNavigator({super.key, required this.child});

  @override
  State<TabNavigator> createState() => TabNavigatorState();
}

class TabNavigatorState extends State<TabNavigator> {
  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateInitialRoutes: (_, __) {
        return [MaterialPageRoute(builder: (_) => widget.child)];
      },
    );
  }
}
