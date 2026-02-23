import 'package:flutter/material.dart';
import 'package:palma_store/core/app_images.dart';
import 'package:palma_store/core/cache/cache_user_repo.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';
import 'package:palma_store/core/widgets/custom_buttom.dart';
import 'package:palma_store/feature/auth/presentation/screens/login_screen.dart';
import 'package:palma_store/feature/auth/presentation/screens/main_page.dart';
import 'package:palma_store/feature/auth/presentation/screens/sign_up_screen.dart';
import 'package:palma_store/feature/auth/presentation/widgets/on_board_body.dart';

class OnBoardPage extends StatefulWidget {
  const OnBoardPage({super.key});

  @override
  State<OnBoardPage> createState() => _OnBoardPageState();
}

class _OnBoardPageState extends State<OnBoardPage> {
  int currentIndex = 0;
  final pageController = PageController();
  void nextPage() {
    if (currentIndex < 2) {
      pageController.nextPage(
        duration: Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignUpScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = CacheUserRepo.isLoggedIn();
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.patternBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(height: 30),
              Container(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => MainPage()),
                    );
                  },
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 300,
                height: 100,
                child: Image(image: AssetImage(AppImages.logoGreen)),
              ),
              SizedBox(height: 0),

              // Center(
              //   child: Text(
              //     "Welcome To \n  Our Store ",
              //     style: AppStyles.textadds,
              //   ),
              // ),
              // SizedBox(height: 10),
              // Center(
              //   child: Text(
              //     "Get your needs delivered \n     as fast as one hour ",
              //     style: AppStyles.whiteDescription,
              //   ),
              // ),
              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  children: [
                    OnBoardBody(
                      image: AppImages.model3,
                      title: "Welcome To Palma Store ",
                      subtitle:
                          "Nomad Sun Waterproof Vest,\nreversible puffer vest with bold\nall-over prints on each side. ",
                    ),
                    OnBoardBody(
                      image: AppImages.model1,
                      title: "Pick What You Love",
                      subtitle:
                          "Macrame slides to accompany you all summer!\nWith beads and shells to match the summer vibes!\nAvailable in 3 more colors.",
                    ),
                    OnBoardBody(
                      image: AppImages.model2,
                      title: "Love It. Buy It Later. .",
                      subtitle:
                          "Tropical Living Quilted Sleeve Black,\nKeep your tech happy and safe! These sleeves\ncome with handy pockets for everything you need.",
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 5),
                    height: 8,
                    width: currentIndex == index ? 18 : 8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: currentIndex == index
                          ? AppColors.primaryGreen
                          : AppColors.primaryoffwhite,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              CustomButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          isLoggedIn ? MainPage() : LoginScreen(),
                    ),
                  );
                },
                text: "Get Started",
                radius: 40.00,
                color: AppColors.primaryGreen,
                style: AppStyles.textButtonOffWhite,
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
