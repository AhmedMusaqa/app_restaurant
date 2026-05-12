import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/features/menu/data/menu_service.dart';
import 'package:res_app/features/menu/logic/menu_controller.dart' as menu_logic;

class CategoryManagementDialog extends StatefulWidget {
  const CategoryManagementDialog({super.key});

  @override
  State<CategoryManagementDialog> createState() => _CategoryManagementDialogState();
}

class _CategoryManagementDialogState extends State<CategoryManagementDialog> {
  final menu_logic.MenuController menuController = Get.find();
  final MenuService _service = MenuService();
  final _nameController = TextEditingController();
  File? _imageFile;
  bool _isSaving = false;

  Future<void> _pickImage() async {
    final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _imageFile = File(image.path));
    }
  }

  Future<void> _save() async {
    if (_nameController.text.isEmpty) return;

    try {
      setState(() => _isSaving = true);
      final success = await _service.addCategory(
        name: _nameController.text,
        image: _imageFile,
      );

      if (success) {
        menuController.fetchCategories();
        _nameController.clear();
        setState(() => _imageFile = null);
        Get.snackbar("Success", "تمت إضافة التصنيف", backgroundColor: Colors.green, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.backgroundBottom,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("إدارة التصنيفات", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.fieldBackground,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: _imageFile != null 
                    ? ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.file(_imageFile!, fit: BoxFit.cover))
                    : const Icon(Icons.add_a_photo, color: Colors.white38, size: 20),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: TextField(
                  controller: _nameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "اسم التصنيف الجديد",
                    hintStyle: const TextStyle(color: Colors.white24),
                    filled: true,
                    fillColor: AppColors.fieldBackground,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                onPressed: _isSaving ? null : _save,
                icon: _isSaving 
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.add_circle, color: AppColors.primaryBlue, size: 35),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white10),
          const SizedBox(height: 10),
          Flexible(
            child: Obx(() {
              return ListView.builder(
                shrinkWrap: true,
                itemCount: menuController.categories.length,
                itemBuilder: (context, index) {
                  final cat = menuController.categories[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 40, height: 40,
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.fieldBackground),
                      child: ClipOval(
                        child: Image.network(
                          cat.imageUrl,
                          fit: BoxFit.cover,
                          headers: const {
                            "Bypass-Tunnel-Reminder": "true",
                            "User-Agent": "PostmanRuntime/7.36.0" 
                          },
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 20, color: Colors.grey),
                        ),
                      ),
                    ),
                    title: Text(cat.name, style: const TextStyle(color: Colors.white)),
                    trailing: const Icon(Icons.chevron_left, color: Colors.white24),
                  );
                },
              );
            }),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
