import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';
import 'package:res_app/features/profile/logic/profile_cubit.dart';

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
            const Divider(color: Colors.white12),
            _buildStatusToggle(context),
            const Divider(color: Colors.white12),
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
                    Get.toNamed(AppRoutes.categories);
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

                  _drawerItem(Icons.info_outline, "معلومات المطعم", () {
                    Get.back();
                    Get.toNamed(AppRoutes.restaurantInfo);
                  }),

                  _drawerItem(Icons.settings_outlined, "الإعدادات", () {
                    Get.back();
                    Get.toNamed(AppRoutes.settings);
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

  Widget _buildStatusToggle(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoaded) {
          final bool isOpen = state.user.restaurantStatus == 'open';
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isOpen 
                  ? Colors.green.withOpacity(0.1) 
                  : Colors.redAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isOpen ? Colors.green.withOpacity(0.3) : Colors.redAccent.withOpacity(0.3),
              ),
            ),
            child: SwitchListTile(
              title: Text(
                isOpen ? "حالة المطعم: مفتوح" : "حالة المطعم: مغلق",
                style: TextStyle(
                  color: isOpen ? Colors.greenAccent : Colors.redAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                isOpen ? "المطعم يظهر للعملاء الآن" : "المطعم مختفي من تطبيق العملاء",
                style: const TextStyle(color: Colors.white54, fontSize: 11),
              ),
              value: isOpen,
              activeColor: Colors.greenAccent,
              activeTrackColor: Colors.green.withOpacity(0.5),
              inactiveThumbColor: Colors.redAccent,
              inactiveTrackColor: Colors.red.withOpacity(0.5),
              onChanged: (bool value) async {
                try {
                  await context.read<ProfileCubit>().toggleStatus();
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("فشل تحديث الحالة: $e"),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  }
                }
              },
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}