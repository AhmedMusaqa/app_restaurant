import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';
import 'package:res_app/features/menu/ui/widgets/category_management_dialog.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.8,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerItem(Icons.dashboard_outlined, "الرئيسية", () {
                    Get.back();
                    Get.offAllNamed(AppRoutes.home);
                  }),
                  
                  _drawerItem(Icons.restaurant_menu, "إدارة المنيو", () {
                    Get.back();
                    Get.toNamed(AppRoutes.menu);
                  }),

                  _drawerItem(Icons.category_outlined, "إدارة الأصناف", () {
                    Get.back();
                    _showCategoryManagement(Get.context!);
                  }),

                  _drawerItem(Icons.shopping_cart, "إدارة الطلبات", () {
                    Get.back(); // إغلاق الدرور
                    Get.toNamed(AppRoutes.ordersDashboard); // المسار الصحيح الموحد
                  }),

                  _drawerItem(Icons.history, "سجل الطلبات", () {
                    Get.back();
                    Get.toNamed(AppRoutes.orderHistory);
                  }),

                  _drawerItem(Icons.calendar_month, "طلبات مجدولة", () {
                    Get.back();
                    Get.toNamed(AppRoutes.scheduledOrders);
                  }),

                  const Divider(color: Colors.white24),

                  _drawerItem(Icons.person_outline, "الملف الشخصي", () {
                    Get.back();
                    Get.toNamed(AppRoutes.profile);
                  }),

                  _drawerItem(Icons.bar_chart, "التقارير المالية", () {
                    Get.back();
                    Get.toNamed(AppRoutes.earningsOverview);
                  }),

                  _drawerItem(Icons.settings_outlined, "الإعدادات", () {
                    Get.back();
                    Get.toNamed(AppRoutes.accountOverview);
                  }),

                  const SizedBox(height: 20),
                  _drawerItem(Icons.logout, "تسجيل الخروج", _handleLogout, isDanger: true),

                  _drawerItem(Icons.star_outline, "التقييمات", () {
                  Get.back();
                  Get.toNamed(AppRoutes.reviews);
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, bottom: 20),
      child: const Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.primaryBlue,
            child: Icon(Icons.restaurant, size: 40, color: Colors.white),
          ),
          SizedBox(height: 10),
          Text("إدارة المطعم", 
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap, {bool isDanger = false}) {
    return ListTile(
      leading: Icon(icon, color: isDanger ? Colors.redAccent : Colors.white70),
      title: Text(title, style: TextStyle(color: isDanger ? Colors.redAccent : Colors.white)),
      onTap: onTap,
    );
  }

  void _handleLogout() {
    Get.offAllNamed(AppRoutes.login);
  }

  void _showCategoryManagement(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const CategoryManagementDialog(),
    );
  }
}