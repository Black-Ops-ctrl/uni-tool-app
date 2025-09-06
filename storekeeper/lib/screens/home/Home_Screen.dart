import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:storekeeper/screens/home/Borrow_Resources/Borrow_Screen.dart';
import 'package:storekeeper/screens/home/Buy_Resources/Buy_Screen.dart';
import 'package:storekeeper/screens/home/Cart_Screen.dart';
import 'package:storekeeper/screens/home/Drawer.dart';
import 'package:storekeeper/screens/home/Logout_Screen.dart';
import 'package:storekeeper/screens/home/Order_Screen.dart';
import '../../core/app_styles.dart';
import '../../core/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    const HomeContent(),
    const CartScreen(),
    const OrderScreen(),
    const LogoutScreen(),
  ];

  void onItemTapped(int index) {
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      drawer: const CustomDrawer(),
      body: screens[selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 16.0, left: 15.0, right: 15.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Container(
            height: 60.h,
            decoration: BoxDecoration(
              gradient: AppTheme.background,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                navItem(Icons.home, "home".tr, 0),
                navItem(Icons.shopping_cart, "cart".tr, 1),
                navItem(Icons.receipt_long, "order".tr, 2),
                navItem(Icons.logout, "logout".tr, 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget navItem(IconData icon, String label, int index) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => onItemTapped(index),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
        decoration: isSelected
            ? BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(50),
        )
            : null,
        child: Row(
          children: [
            Icon(icon, size: 26.sp, color: AppTheme.primaryColor),
            if (isSelected) ...[
              SizedBox(width: 5.w),
              Text(
                label,
                style: TextStyle(fontSize: 11.sp, color: AppTheme.primaryColor),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  void _hideKeyboard() {
    if (_focusNode.hasFocus) _focusNode.unfocus();
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      height: 1.sh,
      decoration: const BoxDecoration(
        gradient: AppTheme.background,
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Top Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
              child: Row(
                children: [
                  Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu, color: AppTheme.primaryColor),
                      onPressed: () {
                        _hideKeyboard();
                        Scaffold.of(context).openDrawer();
                      },
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "app_title".tr,
                    style: AppStyles.large.copyWith(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),

            // Top Image
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Image.asset(
                "assets/images/signin/signin.png",
                height: 100.h,
                fit: BoxFit.contain,
              ),
            ),

            // Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: TextField(
                controller: _searchController,
                focusNode: _focusNode,
                decoration: InputDecoration(
                  hintText: "search_hint".tr,
                  hintStyle: TextStyle(fontSize: 14.sp),
                  filled: true,
                  fillColor: AppTheme.primaryColor,
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(32.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _hideKeyboard(),
                onTapOutside: (_) => _hideKeyboard(),
              ),
            ),

            SizedBox(height: 30.h),

            // White Container with Buttons at TOP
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
                  padding: EdgeInsets.all(10.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Buy Button
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const BuyScreen());
                            },
                            child: Container(
                              width: 140.w,
                              height: 150.h,
                              padding: EdgeInsets.all(15.w),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.blue),
                                borderRadius: BorderRadius.circular(16.r),
                                color: AppTheme.primaryColor,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/home/buy.png",
                                    height: 60.h,
                                  ),
                                  SizedBox(height: 10.h),
                                  Text(
                                    "buy_resource".tr,
                                    textAlign: TextAlign.center,
                                    style: AppStyles.small1.copyWith(
                                      color: AppTheme.secondaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Borrow Button
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const BorrowScreen());
                            },
                            child: Container(
                              width: 140.w,
                              height: 150.h,
                              padding: EdgeInsets.all(15.w),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.blue),
                                borderRadius: BorderRadius.circular(16.r),
                                color: Colors.white,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/home/borrow.png",
                                    height: 60.h,
                                  ),
                                  SizedBox(height: 10.h),
                                  Text(
                                    "borrow_resource".tr,
                                    textAlign: TextAlign.center,
                                    style: AppStyles.small1.copyWith(
                                      color: AppTheme.secondaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
