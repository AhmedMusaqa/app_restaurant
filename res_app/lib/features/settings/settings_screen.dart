import 'package:flutter/material.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'account_settings_screen.dart';
import 'restaurant_settings_screen.dart';
import 'notification_settings_screen.dart';
import 'language_screen.dart';
import 'earnings_screen.dart';
import 'offers_screen.dart';
import 'security_screen.dart';
import 'support_screen.dart';
import 'about_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("الإعدادات",
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.backgroundTop,
              AppColors.backgroundBottom,
            ],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 110, 20, 20),
          physics: const BouncingScrollPhysics(),
          children: [
            _settingsButton(context, "إعدادات الحساب", Icons.person_outline, const AccountSettingsScreen()),
            _settingsButton(context, "إعدادات المطعم", Icons.restaurant_menu, const RestaurantSettingsScreen()),
            _settingsButton(context, "إعدادات الإشعارات", Icons.notifications_none, const NotificationSettingsScreen()),
            _settingsButton(context, "اللغة", Icons.language, const LanguageScreen()),
            _settingsButton(context, "التقارير المالية", Icons.attach_money, const EarningsOverviewScreen()),
            _settingsButton(context, "العروض والخصومات", Icons.local_offer_outlined, const OffersScreen()),
            _settingsButton(context, "الأمان والخصوصية", Icons.security, const SecurityScreen()),
            _settingsButton(context, "الدعم الفني", Icons.headset_mic_outlined, const SupportScreen()),
            _settingsButton(context, "عن التطبيق", Icons.info_outline, const AboutScreen()),
          ],
        ),
      ),
    );
  }

  Widget _settingsButton(
      BuildContext context, String title, IconData icon, Widget page) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.fieldBackground,
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: const BorderSide(color: Colors.white10),
          ),
          elevation: 0,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryBlue, size: 24),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
          ],
        ),
      ),
    );
  }
}
