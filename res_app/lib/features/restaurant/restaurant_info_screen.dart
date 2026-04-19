import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:res_app/core/constants/app_colors.dart';

class RestaurantInfoScreen extends StatefulWidget {
  const RestaurantInfoScreen({super.key});

  @override
  State<RestaurantInfoScreen> createState() => _RestaurantInfoScreenState();
}

class _RestaurantInfoScreenState extends State<RestaurantInfoScreen> {
  bool _isEditing = false;

  final TextEditingController _nameController = TextEditingController(text: "مطعم النخبة");
  final TextEditingController _locationController = TextEditingController(text: "الرياض، حي الياسمين، شارع 14");
  final TextEditingController _phoneController = TextEditingController(text: "0501234567");
  final TextEditingController _descController = TextEditingController(text: "أفضل مطعم لتقديم الوجبات السريعة والمشويات بمذاق لا ينسى.");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("معلومات المطعم", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.check : Icons.edit, color: AppColors.primaryBlue),
            onPressed: () {
              setState(() {
                if (_isEditing) {
                  // هنا يتم حفظ البيانات
                  Get.snackbar("نجاح", "تم حفظ معلومات المطعم بنجاح", 
                      backgroundColor: Colors.greenAccent, colorText: Colors.black, snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(20));
                }
                _isEditing = !_isEditing;
              });
            },
          ),
        ],
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.backgroundTop,
              AppColors.backgroundBottom,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 110, 20, 20),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // Logo/Icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.fieldBackground,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primaryBlue, width: 2),
                ),
                child: const Icon(Icons.storefront, size: 60, color: AppColors.primaryBlue),
              ),
              const SizedBox(height: 30),

              _buildInfoField("اسم المطعم", Icons.restaurant, _nameController),
              const SizedBox(height: 20),

              _buildInfoField("رقم الجوال", Icons.phone, _phoneController, isNumber: true),
              const SizedBox(height: 20),

              _buildInfoField("العنوان / الموقع", Icons.location_on, _locationController),
              const SizedBox(height: 20),

              _buildInfoField("وصف المطعم", Icons.description, _descController, isMultiLine: true),

              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isEditing ? Colors.greenAccent : AppColors.primaryBlue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    setState(() {
                      if (_isEditing) {
                        Get.snackbar("نجاح", "تم حفظ معلومات المطعم بنجاح", 
                            backgroundColor: Colors.greenAccent, colorText: Colors.black, snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(20));
                      }
                      _isEditing = !_isEditing;
                    });
                  },
                  child: Text(
                    _isEditing ? "حفظ التعديلات" : "تعديل البيانات", 
                    style: TextStyle(
                      color: _isEditing ? Colors.black : Colors.white, 
                      fontSize: 16, 
                      fontWeight: FontWeight.bold
                    )
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoField(String label, IconData icon, TextEditingController controller, {bool isNumber = false, bool isMultiLine = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: !_isEditing,
          keyboardType: isNumber ? TextInputType.phone : (isMultiLine ? TextInputType.multiline : TextInputType.text),
          maxLines: isMultiLine ? 4 : 1,
          style: TextStyle(color: _isEditing ? Colors.white : Colors.white70),
          decoration: InputDecoration(
            prefixIcon: isMultiLine 
                ? Padding(padding: const EdgeInsets.only(bottom: 60), child: Icon(icon, color: AppColors.primaryBlue)) 
                : Icon(icon, color: AppColors.primaryBlue),
            filled: true,
            fillColor: AppColors.fieldBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: _isEditing ? AppColors.primaryBlue : Colors.white10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: _isEditing ? Colors.white24 : Colors.transparent),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primaryBlue),
            ),
          ),
        ),
      ],
    );
  }
}