import 'dart:async'; // 1. لازم تضيف الـ Import ده عشان الـ Timer يشتغل
import 'package:flutter/material.dart';
import 'package:palma_store/core/app_images.dart';

class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  final PageController controller = PageController();
  int currentPage = 0;
  Timer? timer;

  final List<String> banners = [
    AppImages.banner3,
    AppImages.banner2,
    AppImages.banner1,
  ];

  @override
  void initState() {
    super.initState();

    // --- مكان الـ Auto-play بالظبط هنا ---
    timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (currentPage < banners.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }

      if (controller.hasClients) {
        controller.animateToPage(
          currentPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        controller: controller,
        itemCount: banners.length,
        onPageChanged: (index) {
          currentPage = index;
        },
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                banners[index],
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          );
        },
      ),
    );
  }
}
