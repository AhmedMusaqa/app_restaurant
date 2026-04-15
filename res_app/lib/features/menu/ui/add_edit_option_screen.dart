import 'package:flutter/material.dart';
import 'package:res_app/core/constants/app_colors.dart';

class AddEditOptionScreen extends StatefulWidget {
  const AddEditOptionScreen({super.key});

  @override
  State<AddEditOptionScreen> createState() => _AddEditOptionScreenState();
}

class _AddEditOptionScreenState extends State<AddEditOptionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('إضافة خيار جديد', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 110, 20, 20),
          child: Column(
            children: [
              _buildField("اسم الخيار (مثلاً: جبنة إضافية)", Icons.edit),
              const SizedBox(height: 20),
              _buildField("السعر الإضافي", Icons.attach_money, isNumber: true),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(color: AppColors.fieldBackground, borderRadius: BorderRadius.circular(12)),
                child: SwitchListTile(
                  title: const Text("متاح حالياً؟", style: TextStyle(color: Colors.white)),
                  value: true,
                  activeColor: AppColors.primaryBlue,
                  onChanged: (v) {},
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text("حفظ الخيار", style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String hint, IconData icon, {bool isNumber = false}) {
    return TextFormField(
      style: const TextStyle(color: Colors.white),
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: hint,
        labelStyle: const TextStyle(color: Colors.white60),
        prefixIcon: Icon(icon, color: AppColors.primaryBlue),
        filled: true,
        fillColor: AppColors.fieldBackground,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }
}