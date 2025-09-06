import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:storekeeper/screens/home/Borrow_Resources/Borrow_Products_Screen.dart';
import 'package:storekeeper/screens/home/Home_Screen.dart';
import '../../../core/app_styles.dart';
import '../../../core/app_theme.dart';

class BorrowScreen extends StatefulWidget {
  const BorrowScreen({super.key});

  @override
  State<BorrowScreen> createState() => _BorrowScreenState();
}

class _BorrowScreenState extends State<BorrowScreen> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAll(() => const HomeScreen());
        return false;
      },
      child: Scaffold(
        body: Container(
          width: 1.sw,
          height: 1.sh,
          decoration: const BoxDecoration(
            gradient: AppTheme.background,
          ),
          child: SafeArea(
            child: Column(
              children: [
                // ===== Back + Center Title =====
                Padding(
                  padding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Centered Title
                      Text(
                        "app_title".tr,
                        style: AppStyles.large.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // Back Button (Left)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () => Get.offAll(() => const HomeScreen()),
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: AppTheme.primaryColor,
                            size: 20.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ===== Signin Image =====
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Image.asset(
                    "assets/images/signin/signin.png",
                    height: 100.h,
                    fit: BoxFit.contain,
                  ),
                ),

                // ===== White Container with Grid =====
                Expanded(
                  child: Container(
                    width: 1.sw,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30.r),
                        topRight: Radius.circular(30.r),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(15.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Section Title
                          Text(
                            "borrow_resource".tr,
                            style: AppStyles.medium1.copyWith(
                              color: AppTheme.secondaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 30.h),

                          // Grid Buttons
                          Expanded(
                            child: GridView.count(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16.w,
                              mainAxisSpacing: 16.h,
                              childAspectRatio: 1.55,
                              children: [
                                buildGridItem(
                                  "assets/images/buy/buy1.png",
                                  "Pharmacy".tr,
                                      () {},
                                ),
                                buildGridItem(
                                  "assets/images/buy/buy2.png",
                                  "Engineering".tr,
                                      () {},
                                ),
                                buildGridItem(
                                  "assets/images/buy/buy8.png",
                                  "Fashion design".tr,
                                      () {},
                                ),
                                buildGridItem(
                                  "assets/images/buy/buy7.png",
                                  "Information Technology".tr,
                                      () => Get.to(() =>
                                  const BorrowITProductsScreen()),
                                ),
                                buildGridItem(
                                  "assets/images/buy/buy3.png",
                                  "Business studies".tr,
                                      () {},
                                ),
                                buildGridItem(
                                  "assets/images/buy/buy6.png",
                                  "Applied Sciences".tr,
                                      () {},
                                ),
                                buildGridItem(
                                  "assets/images/buy/buy5.png",
                                  "Photography".tr,
                                      () {},
                                ),
                                buildGridItem(
                                  "assets/images/buy/buy4.png",
                                  "English Language".tr,
                                      () {},
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Grid Item Widget
  Widget buildGridItem(String imagePath, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue),
          borderRadius: BorderRadius.circular(16.r),
          color: AppTheme.primaryColor,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              height: 60.h,
            ),
            SizedBox(height: 10.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppStyles.small1.copyWith(
                color: AppTheme.secondaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
