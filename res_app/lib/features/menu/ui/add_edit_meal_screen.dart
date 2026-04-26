import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/features/menu/data/menu_service.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';
import 'package:res_app/features/menu/data/models/category_model.dart';
import 'package:res_app/features/menu/logic/menu_cubit.dart';

/// Screen for creating a new meal OR editing an existing one.
/// Pass a [meal] argument via Navigator to pre-fill the form for editing.
class AddEditMealScreen extends StatefulWidget {
  final MealModel? meal; // null  → Add mode | non-null → Edit mode

  const AddEditMealScreen({super.key, this.meal});

  @override
  State<AddEditMealScreen> createState() => _AddEditMealScreenState();
}

class _AddEditMealScreenState extends State<AddEditMealScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _discountCtrl;

  // State
  File? _pickedImage;
  int? _selectedCategoryId;
  List<CategoryModel> _categories = [];
  bool _loadingCategories = true;

  bool get _isEditMode => widget.meal != null;

  @override
  void initState() {
    super.initState();
    final m = widget.meal;
    _nameCtrl     = TextEditingController(text: m?.name ?? '');
    _descCtrl     = TextEditingController(text: m?.description ?? '');
    _priceCtrl    = TextEditingController(text: m?.price.toString() ?? '');
    _discountCtrl = TextEditingController(
        text: m?.discountPrice?.toString() ?? '');

    // ── CRITICAL FIX: Always normalize mealCategoryId to int.
    // If the backend ever returns it as a String (e.g. "3"), the DropdownButton<int>
    // would throw "type 'String' is not a subtype of type 'enum'" internally.
    _selectedCategoryId = _parseIntId(m?.mealCategoryId);

    _fetchCategories();
  }

  /// Safely converts any dynamic ID (int, String, double, null) to int?.
  int? _parseIntId(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    _discountCtrl.dispose();
    super.dispose();
  }

  // ─────────────────────────── API ──────────────────────────────────────────

  Future<void> _fetchCategories() async {
    try {
      final service = MenuService();
      final cats = await service.getCategories();
      if (mounted) setState(() { _categories = cats; _loadingCategories = false; });
    } catch (_) {
      if (mounted) setState(() => _loadingCategories = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategoryId == null) {
      _showError('يرجى اختيار تصنيف الوجبة');
      return;
    }

    final cubit        = context.read<MenuCubit>();
    final name         = _nameCtrl.text.trim();
    final desc         = _descCtrl.text.trim();
    final price        = double.tryParse(_priceCtrl.text.trim()) ?? 0;
    final discount     = double.tryParse(_discountCtrl.text.trim());
    final categoryId   = _selectedCategoryId!;
    
    if (_isEditMode) {
      await cubit.updateMeal(
        id:            widget.meal!.id,
        name:          name,
        description:   desc,
        price:         price,
        discountPrice: discount,
        categoryId:    categoryId,
        imageFile:     _pickedImage,
      );
    } else {
      await cubit.addMeal(
        name:          name,
        description:   desc,
        price:         price,
        discountPrice: discount,
        categoryId:    categoryId,
        imageFile:     _pickedImage,
      );
    }
  }

  // ─────────────────────────── Image picker ─────────────────────────────────

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 80);
    if (picked != null && mounted) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1032),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library, color: AppColors.primaryBlue),
              title: const Text('من المعرض', style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); _pickImage(ImageSource.gallery); },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: AppColors.primaryBlue),
              title: const Text('التقاط صورة', style: TextStyle(color: Colors.white)),
              onTap: () { Navigator.pop(context); _pickImage(ImageSource.camera); },
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────── Build ────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          _isEditMode ? 'تعديل الوجبة' : 'إضافة وجبة جديدة',
          style: const TextStyle(color: Colors.white),
        ),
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
        child: BlocListener<MenuCubit, MenuState>(
          listener: (context, state) {
            if (state is MenuSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم حفظ الوجبة بنجاح'),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pop(context);
            } else if (state is MenuError) {
              _showError(state.message);
            }
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 110, 20, 40),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Image picker ──────────────────────────────────────────
                _buildImagePicker(),
                const SizedBox(height: 24),

                // ── Name ──────────────────────────────────────────────────
                _buildField(
                  controller:  _nameCtrl,
                  label:       'اسم الوجبة',
                  icon:        Icons.restaurant_menu,
                  validator:   (v) => v!.trim().isEmpty ? 'اسم الوجبة مطلوب' : null,
                ),
                const SizedBox(height: 16),

                // ── Description ───────────────────────────────────────────
                _buildField(
                  controller: _descCtrl,
                  label:      'الوصف',
                  icon:       Icons.description_outlined,
                  maxLines:   3,
                  validator:  (v) => v!.trim().isEmpty ? 'الوصف مطلوب' : null,
                ),
                const SizedBox(height: 16),

                // ── Price row ─────────────────────────────────────────────
                Row(
                  children: [
                    Expanded(
                      child: _buildField(
                        controller: _priceCtrl,
                        label:      'السعر',
                        icon:       Icons.attach_money,
                        isNumber:   true,
                        validator:  (v) {
                          if (v!.trim().isEmpty) return 'السعر مطلوب';
                          if (double.tryParse(v) == null) return 'رقم غير صالح';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildField(
                        controller: _discountCtrl,
                        label:      'سعر العرض (اختياري)',
                        icon:       Icons.discount_outlined,
                        isNumber:   true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // ── Category dropdown ─────────────────────────────────────
                _buildCategoryDropdown(),
                const SizedBox(height: 32),

                // ── Submit button ─────────────────────────────────────────
                BlocBuilder<MenuCubit, MenuState>(
                  builder: (context, state) {
                    final isLoading = state is MenuActionLoading;
                    return SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: isLoading ? null : _submit,
                        child: isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2.5))
                            : Text(
                                _isEditMode ? 'حفظ التعديلات' : 'إضافة الوجبة',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

  // ─────────────────────── Private widgets ──────────────────────────────────

  Widget _buildImagePicker() {
    // Determine preview source: picked file > existing URL > nothing
    final existingUrl = widget.meal?.imageUrl;

    return GestureDetector(
      onTap: _showImageSourceSheet,
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          color: AppColors.fieldBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white24),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: _pickedImage != null
              ? Image.file(_pickedImage!, fit: BoxFit.cover,
                  width: double.infinity)
              : (existingUrl != null
                  ? Image.network(
                      existingUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      loadingBuilder: (_, child, progress) =>
                          progress == null ? child
                              : const Center(child: CircularProgressIndicator(
                                  color: AppColors.primaryBlue)),
                      errorBuilder: (_, __, ___) => _imagePlaceholder(),
                    )
                  : _imagePlaceholder()),
        ),
      ),
    );
  }

  Widget _imagePlaceholder() => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.add_photo_alternate_outlined,
              size: 48, color: AppColors.primaryBlue),
          SizedBox(height: 8),
          Text('اضغط لإضافة صورة',
              style: TextStyle(color: Colors.white54, fontSize: 13)),
        ],
      );

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isNumber = false,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller:   controller,
      style:        const TextStyle(color: Colors.white),
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines:     maxLines,
      validator:    validator,
      decoration: InputDecoration(
        labelText:  label,
        labelStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: AppColors.primaryBlue),
        filled:     true,
        fillColor:  AppColors.fieldBackground,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
                const BorderSide(color: AppColors.primaryBlue, width: 1.5)),
        errorStyle: const TextStyle(color: Colors.redAccent),
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    if (_loadingCategories) {
      return const Center(
          child: CircularProgressIndicator(color: AppColors.primaryBlue));
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.fieldBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          // CRITICAL: value must be an int (or null), NEVER a String.
          // _selectedCategoryId is already normalized to int? in initState.
          value: _selectedCategoryId,
          dropdownColor: const Color(0xFF1E1032),
          hint: const Text('اختر تصنيف الوجبة',
              style: TextStyle(color: Colors.white54)),
          style: const TextStyle(color: Colors.white),
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.primaryBlue),
          isExpanded: true,
          // Each item value is explicitly cast to int (from CategoryModel.id which is int)
          items: _categories.map((cat) {
            return DropdownMenuItem<int>(
              value: cat.id, // CategoryModel.id is already typed as int
              child: Text(cat.name),
            );
          }).toList(),
          onChanged: (int? val) => setState(() => _selectedCategoryId = val),
        ),
      ),
    );
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.redAccent));
  }
}
