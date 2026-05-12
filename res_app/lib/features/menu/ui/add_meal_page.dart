import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/features/menu/data/menu_service.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';
import 'package:res_app/features/menu/logic/menu_controller.dart' as menu_logic;

class AddMealPage extends StatefulWidget {
  final MealModel? meal;
  const AddMealPage({super.key, this.meal});

  @override
  State<AddMealPage> createState() => _AddMealPageState();
}

class _AddMealPageState extends State<AddMealPage> {
  final menu_logic.MenuController menuController = Get.find();
  final MenuService _service = MenuService();
  
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _discountController = TextEditingController();
  
  int? _selectedCategoryId;
  File? _imageFile;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    if (widget.meal != null) {
      _nameController.text = widget.meal!.name;
      _descController.text = widget.meal!.description;
      _priceController.text = widget.meal!.price.toString();
      _discountController.text = widget.meal!.discountPrice?.toString() ?? "";
      _selectedCategoryId = widget.meal!.category?.id;
    }
  }

  Future<void> _pickImage() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _imageFile = File(image.path));
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategoryId == null) {
      Get.snackbar("Error", "الرجاء اختيار تصنيف", backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    try {
      setState(() => _isSaving = true);
      final success = await _service.saveMeal(
        id: widget.meal?.id,
        name: _nameController.text,
        description: _descController.text,
        price: double.parse(_priceController.text),
        discountPrice: _discountController.text.isNotEmpty ? double.parse(_discountController.text) : null,
        categoryId: _selectedCategoryId!,
        image: _imageFile,
      );

      if (success) {
        menuController.fetchMeals();
        Get.back();
        Get.snackbar("Success", widget.meal == null ? "تمت إضافة الوجبة" : "تم تحديث الوجبة", 
          backgroundColor: Colors.green, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBottom,
      appBar: AppBar(
        title: Text(widget.meal == null ? "إضافة وجبة" : "تعديل وجبة", style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: 150, height: 150,
                    decoration: BoxDecoration(
                      color: AppColors.fieldBackground,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: _imageFile != null 
                      ? ClipRRect(borderRadius: BorderRadius.circular(20), child: Image.file(_imageFile!, fit: BoxFit.cover))
                      : widget.meal != null 
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(20), 
                            child: Image.network(
                              widget.meal!.imageUrl, 
                              fit: BoxFit.cover,
                              headers: const {
                                "Bypass-Tunnel-Reminder": "true",
                                "User-Agent": "PostmanRuntime/7.36.0" 
                              },
                              errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.broken_image, size: 40, color: Colors.grey)),
                            ),
                          )
                        : const Icon(Icons.add_a_photo, color: Colors.white38, size: 40),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              _buildField("اسم الوجبة", _nameController, Icons.restaurant),
              const SizedBox(height: 15),
              _buildField("وصف الوجبة", _descController, Icons.description, maxLines: 3),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: _buildField("السعر الأساسي", _priceController, Icons.attach_money, isNumber: true)),
                  const SizedBox(width: 15),
                  Expanded(child: _buildField("سعر الخصم", _discountController, Icons.money_off, isNumber: true, isRequired: false)),
                ],
              ),
              const SizedBox(height: 15),
              _buildCategoryDropdown(),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: _isSaving ? null : _save,
                  child: _isSaving 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(widget.meal == null ? "إضافة الوجبة" : "حفظ التعديلات", style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, IconData icon, {int maxLines = 1, bool isNumber = false, bool isRequired = true}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      validator: (val) => isRequired && (val == null || val.isEmpty) ? "هذا الحقل مطلوب" : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: AppColors.primaryBlue, size: 20),
        filled: true,
        fillColor: AppColors.fieldBackground,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: AppColors.fieldBackground,
          borderRadius: BorderRadius.circular(15),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _selectedCategoryId,
            dropdownColor: AppColors.backgroundBottom,
            hint: const Text("اختر التصنيف", style: TextStyle(color: Colors.white54)),
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down, color: AppColors.primaryBlue),
            items: menuController.categories.map((cat) {
              return DropdownMenuItem<int>(
                value: cat.id,
                child: Text(cat.name, style: const TextStyle(color: Colors.white)),
              );
            }).toList(),
            onChanged: (val) => setState(() => _selectedCategoryId = val),
          ),
        ),
      );
    });
  }
}
