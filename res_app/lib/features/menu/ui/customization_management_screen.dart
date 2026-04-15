import 'package:flutter/material.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';
import '../data/models/customization_model.dart';

class CustomizationManagementScreen extends StatelessWidget {
  final String mealName;
  const CustomizationManagementScreen({super.key, required this.mealName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('خيارات $mealName', style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
          children: [
            _buildGroupCard(context, "التحكم في الحجم"),
            _buildGroupCard(context, "إضافات الصوص"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
       backgroundColor: AppColors.primaryBlue,
       onPressed: () => Navigator.pushNamed(context, AppRoutes.addEditOption), // تأكد من هذا السطر
       label: const Text("إضافة مجموعة", style: TextStyle(color: Colors.white)),
       icon: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildGroupCard(BuildContext context, String title) {
    return Card(
      color: AppColors.fieldBackground,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          ListTile(
            title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.edit_note, color: AppColors.primaryBlue),
          ),
          const Divider(color: Colors.white10, height: 1),
          _buildOptionTile("خيار 1", "2.00"),
          _buildOptionTile("خيار 2", "0.00"),
        ],
      ),
    );
  }

  Widget _buildOptionTile(String name, String price) {
    return ListTile(
      title: Text(name, style: const TextStyle(color: Colors.white70)),
      subtitle: Text("+$price USD", style: const TextStyle(color: Colors.greenAccent, fontSize: 12)),
      trailing: Switch(value: true, activeColor: AppColors.primaryBlue, onChanged: (v) {}),
    );
  }
}