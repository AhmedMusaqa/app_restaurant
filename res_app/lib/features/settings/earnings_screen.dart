import 'package:flutter/material.dart';
import 'package:res_app/features/settings/settings_base_layout.dart';
import 'package:res_app/core/constants/app_colors.dart';

class EarningsOverviewScreen extends StatelessWidget {
  const EarningsOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsBaseLayout(
      title: "التقارير المالية",
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            _infoCard("إجمالي الإيرادات", "\$12,450"),
            _infoCard("إجمالي العمولة المخصومة", "\$1,250"),
            _infoCard("صافي الربح", "\$11,200"),
            _infoCard("أرباح اليوم", "\$450"),
            _infoCard("أرباح هذا الأسبوع", "\$2,800"),
            _infoCard("أرباح هذا الشهر", "\$4,200"),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Card(
      color: AppColors.fieldBackground,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text(value, style: const TextStyle(color: Colors.white70)),
      ),
    );
  }
}
