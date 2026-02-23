import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/favorite/cubit/favorite_cubit.dart';
import 'package:palma_store/feature/cart/presentation/screens/check_out_screen.dart';
import 'package:palma_store/feature/home/cubit/categories_cubit.dart';
import 'package:palma_store/feature/home/presentation/screens/home_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/cache/cache_user_repo.dart';
import 'feature/auth/cubit/appAuth/app_auth_cubit.dart';
import 'feature/auth/presentation/screens/splash_screen.dart';
import 'feature/cart/cubit/cart/cart_cubit.dart';
import 'feature/home/cubit/product_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheUserRepo.init(); // supabase
  await Supabase.initialize(
    url: "https://kalyeghxkgorjxpydfxp.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImthbHllZ2h4a2dvcmp4cHlkZnhwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzAzODQxNjQsImV4cCI6MjA4NTk2MDE2NH0.5mfQjD-UxiKE_lpkNhkYLkDktj_61ERpWuOooMkQ1Go",
  );
  runApp(PalmaStore());
}

class PalmaStore extends StatelessWidget {
  const PalmaStore({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppAuthCubit>(create: (context) => AppAuthCubit()),
        BlocProvider(
          create: (context) => ProductCubit()..getAllProducts(),
          child: const HomePage(),
        ),
        BlocProvider(
          create: (context) =>
              CartCubit()..getCartItems(), // الـ .. بتخلي الدالة تشتغل فوراً
          child: const CheckoutScreen(),
        ),
        BlocProvider(create: (context) => FavoriteCubit()..getFavorites()),
        BlocProvider(create: (context) => CategoryCubit()..getCategories()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Palma Store",
        home: SplashScreen(),
      ),
    );
  }
}
