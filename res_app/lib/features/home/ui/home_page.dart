import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'widgets/custom_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isRestaurantOpen = true;
  String _selectedOrderTab = 'الطلبات الجديدة';
  String _selectedCategory = 'الكل';
  int get newOrdersCount => _dummyOrders.where((o) => o['status'] == 'الطلبات الجديدة').length;

  final List<String> _orderTabs = [
    'الطلبات الجديدة',
    'طلبات قيد التنفيذ',
    'طلبات جاهزة',
    'جميع الطلبات'
  ];

  final List<String> _categories = [
    'الكل',
    'وجبات سريعة',
    'مشويات',
    'مشروبات',
    'حلويات'
  ];

  final List<Map<String, dynamic>> _allMeals = [
    {'name': 'برجر كلاسيك', 'price': 25.0, 'category': 'وجبات سريعة'},
    {'name': 'بيتزا مارغريتا', 'price': 30.0, 'category': 'وجبات سريعة'},
    {'name': 'شاورما دجاج', 'price': 15.0, 'category': 'وجبات سريعة'},
    {'name': 'كباب مكس', 'price': 45.0, 'category': 'مشويات'},
    {'name': 'شيش طاووق', 'price': 35.0, 'category': 'مشويات'},
    {'name': 'عصير برتقال', 'price': 10.0, 'category': 'مشروبات'},
    {'name': 'إسبريسو', 'price': 8.0, 'category': 'مشروبات'},
    {'name': 'كنافة نابلسية', 'price': 20.0, 'category': 'حلويات'},
    {'name': 'تشيز كيك', 'price': 15.0, 'category': 'حلويات'},
  ];

  final List<Map<String, dynamic>> _dummyOrders = [
    {
      'id': '#1024',
      'status': 'الطلبات الجديدة',
      'customerName': 'أحمد محمد',
      'phone': '0501234567',
      'location': 'حي الياسمين، شارع 14',
      'meals': [
        {'name': 'برجر كلاسيك', 'quantity': 2, 'price': 25.0},
        {'name': 'عصير برتقال', 'quantity': 1, 'price': 10.0},
      ],
      'total': 60.0,
      'time': '10:30 ص'
    },
    {
      'id': '#1025',
      'status': 'الطلبات الجديدة',
      'customerName': 'سعد العتيبي',
      'phone': '0550000000',
      'location': 'حي النرجس، تقاطع 9',
      'meals': [
        {'name': 'شاورما دجاج', 'quantity': 3, 'price': 15.0},
      ],
      'total': 45.0,
      'time': '10:45 ص'
    },
    {
      'id': '#1026',
      'status': 'طلبات قيد التنفيذ',
      'customerName': 'سارة خالد',
      'phone': '0559876543',
      'location': 'حي الملقا، فيلا 12',
      'meals': [
        {'name': 'بيتزا مارغريتا', 'quantity': 1, 'price': 30.0},
        {'name': 'تشيز كيك', 'quantity': 1, 'price': 15.0},
      ],
      'total': 45.0,
      'time': '10:15 ص'
    },
    {
      'id': '#1027',
      'status': 'طلبات جاهزة',
      'customerName': 'فهد عبدالله',
      'phone': '0591112233',
      'location': 'الاستلام من الفرع',
      'meals': [
        {'name': 'كباب مكس', 'quantity': 1, 'price': 45.0},
        {'name': 'شيش طاووق', 'quantity': 2, 'price': 35.0},
      ],
      'total': 115.0,
      'time': '09:50 ص'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBottom,
      extendBodyBehindAppBar: true,
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text("لوحة التحكم",
            style: TextStyle(color: Colors.white, fontSize: 18)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 110, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderSection(),
                    const SizedBox(height: 25),
                    _buildOrderTabs(),
                    const SizedBox(height: 20),
                    _buildOrdersList(),
                    const SizedBox(height: 30),
                    _buildCategoriesFilter(),
                    const SizedBox(height: 30),
                    _buildMenuHeader(),
                    const SizedBox(height: 15),
                    _buildMenuGrid(),
                    const SizedBox(height: 80), // مساحة للـ FAB
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryBlue,
        onPressed: () => _showAddEditMealSheet(context: context),
        child: const Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("مطعم النخبة",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold)),
            Text("أهلاً بك مجدداً يا مدير",
                style: TextStyle(color: Colors.white54, fontSize: 14)),
          ],
        ),
        Row(
          children: [
            Text(_isRestaurantOpen ? "مفتوح" : "مغلق",
                style: TextStyle(
                    color: _isRestaurantOpen
                        ? Colors.greenAccent
                        : Colors.redAccent,
                    fontWeight: FontWeight.bold)),
            Switch(
              value: _isRestaurantOpen,
              activeColor: AppColors.primaryBlue,
              onChanged: (val) => setState(() => _isRestaurantOpen = val),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOrderTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _orderTabs.map((title) {
          bool isSelected = _selectedOrderTab == title;
          return GestureDetector(
            onTap: () => setState(() => _selectedOrderTab = title),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryBlue : AppColors.fieldBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title,
                      style: TextStyle(
                          color: isSelected ? Colors.white : Colors.white60,
                          fontSize: 12,
                          fontWeight: FontWeight.bold)),
                  if (title == 'الطلبات الجديدة' && newOrdersCount > 0) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        newOrdersCount.toString(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOrdersList() {
    List<Map<String, dynamic>> displayedOrders = _selectedOrderTab == 'جميع الطلبات'
        ? _dummyOrders
        : _dummyOrders.where((o) => o['status'] == _selectedOrderTab).toList();

    if (displayedOrders.isEmpty) {
      return Container(
        height: 150,
        alignment: Alignment.center,
        child: const Text('لا توجد طلبات في هذه الفئة',
            style: TextStyle(color: Colors.white54, fontSize: 16)),
      );
    }

    return SizedBox(
      height: 355,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: displayedOrders.length,
        itemBuilder: (context, index) {
          final order = displayedOrders[index];
          return _buildOrderCard(order);
        },
      ),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    Color statusColor;
    switch (order['status']) {
      case 'الطلبات الجديدة':
        statusColor = Colors.redAccent;
        break;
      case 'طلبات قيد التنفيذ':
        statusColor = Colors.orangeAccent;
        break;
      case 'طلبات جاهزة':
        statusColor = Colors.greenAccent;
        break;
      default:
        statusColor = AppColors.primaryBlue;
    }

    return Container(
      width: 290,
      margin: const EdgeInsets.only(left: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.fieldBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("طلب ${order['id']}",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(order['status'],
                    style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.person, color: Colors.white54, size: 16),
              const SizedBox(width: 5),
              Text(order['customerName'], style: const TextStyle(color: Colors.white70, fontSize: 12)),
              const Spacer(),
              const Icon(Icons.access_time, color: Colors.white54, size: 14),
              const SizedBox(width: 4),
              Text(order['time'], style: const TextStyle(color: Colors.white54, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.phone, color: Colors.white54, size: 16),
              const SizedBox(width: 5),
              Text(order['phone'], style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.location_on, color: Colors.white54, size: 16),
              const SizedBox(width: 5),
              Expanded(
                child: Text(order['location'],
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const Divider(color: Colors.white10, height: 20),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: order['meals'].length,
              itemBuilder: (context, i) {
                final meal = order['meals'][i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Text("${meal['quantity']}x", style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold, fontSize: 12)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(meal['name'], style: const TextStyle(color: Colors.white, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                      Text("${meal['price']} \$", style: const TextStyle(color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(color: Colors.white10, height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("الإجمالي", style: TextStyle(color: Colors.white54, fontSize: 12)),
              Text("${order['total']} \$", style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          if (order['status'] == 'الطلبات الجديدة') ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    onPressed: () => _updateOrderStatus(order['id'], 'طلبات قيد التنفيذ'),
                    child: const Text("قبول", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    onPressed: () => _updateOrderStatus(order['id'], 'مرفوض'),
                    child: const Text("رفض", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            )
          ] else if (order['status'] == 'طلبات قيد التنفيذ') ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    onPressed: () => _updateOrderStatus(order['id'], 'طلبات جاهزة'),
                    child: const Text("تجهيز الطلب (جاهز)", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            )
          ]
        ],
      ),
    );
  }

  void _updateOrderStatus(String orderId, String newStatus) {
    setState(() {
      final int index = _dummyOrders.indexWhere((o) => o['id'] == orderId);
      if (index != -1) {
        _dummyOrders[index]['status'] = newStatus;
      }
    });
  }

  Widget _buildCategoriesFilter() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          String category = _categories[index];
          bool isSelected = _selectedCategory == category;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = category),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryBlue.withOpacity(0.2) : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: isSelected ? AppColors.primaryBlue : Colors.white24),
              ),
              child: Center(
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? AppColors.primaryBlue : Colors.white70,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMenuHeader() {
    return const Text("منيو المطعم",
        style: TextStyle(
            color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold));
  }

  Widget _buildMenuGrid() {
    List<Map<String, dynamic>> displayedMeals = _selectedCategory == 'الكل'
        ? _allMeals
        : _allMeals.where((m) => m['category'] == _selectedCategory).toList();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: displayedMeals.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final meal = displayedMeals[index];
        return Container(
          decoration: BoxDecoration(
            color: AppColors.fieldBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10, width: 1),
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius:
                            const BorderRadius.vertical(top: Radius.circular(12)),
                        image: meal['imagePath'] != null
                            ? DecorationImage(
                                image: FileImage(File(meal['imagePath'])),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: meal['imagePath'] == null
                          ? const Icon(Icons.fastfood,
                              color: Colors.white24, size: 30)
                          : null,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(meal['name'],
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text("${meal['price']} \$",
                            style: const TextStyle(
                                color: AppColors.primaryBlue,
                                fontSize: 10,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 0,
                right: 0,
                child: PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Colors.white70),
                  color: AppColors.fieldBackground,
                  onSelected: (value) {
                    if (value == 'edit') {
                      _showAddEditMealSheet(context: context, isEdit: true, initialName: meal['name']);
                    } else if (value == 'delete') {
                      setState(() {
                        _allMeals.remove(meal);
                      });
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: Colors.orangeAccent, size: 20),
                          SizedBox(width: 8),
                          Text('تعديل', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: Colors.redAccent, size: 20),
                          SizedBox(width: 8),
                          Text('حذف', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddEditMealSheet({required BuildContext context, bool isEdit = false, String? initialName}) {
    File? selectedImage;
    
    Map<String, dynamic>? mealToEdit;
    if (isEdit && initialName != null) {
      try {
        mealToEdit = _allMeals.firstWhere((m) => m['name'] == initialName);
        if (mealToEdit['imagePath'] != null) {
          selectedImage = File(mealToEdit['imagePath']);
        }
      } catch (e) {
        // ignore
      }
    }

    final TextEditingController nameController = TextEditingController(text: mealToEdit?['name'] ?? '');
    final TextEditingController priceController = TextEditingController(text: mealToEdit?['price']?.toString() ?? '');
    final TextEditingController descController = TextEditingController(text: mealToEdit?['description'] ?? '');
    String sheetSelectedCategory = mealToEdit?['category'] ?? (_selectedCategory == 'الكل' ? '' : _selectedCategory);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.backgroundBottom,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setStateSheet) {
            Future<void> _pickImage() async {
              final ImagePicker picker = ImagePicker();
              final XFile? image = await picker.pickImage(source: ImageSource.gallery);
              if (image != null) {
                setStateSheet(() {
                  selectedImage = File(image.path);
                });
              }
            }

            return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                  top: 20,
                  left: 20,
                  right: 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(isEdit ? "تعديل الوجبة" : "إضافة وجبة جديدة",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    
                    // حاوية رفع الصورة
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: double.infinity,
                        height: 120,
                        decoration: BoxDecoration(
                          color: AppColors.fieldBackground,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.white24, style: BorderStyle.solid),
                          image: selectedImage != null
                              ? DecorationImage(
                                  image: FileImage(selectedImage!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: selectedImage == null
                            ? const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt, color: Colors.white54, size: 40),
                                  SizedBox(height: 10),
                                  Text("اضغط لرفع صورة من المعرض", style: TextStyle(color: Colors.white54, fontSize: 12)),
                                ],
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 20),

                // اسم الوجبة
                _buildFormField(hint: "اسم الوجبة", icon: Icons.restaurant, controller: nameController),
                const SizedBox(height: 15),

                // السعر
                _buildFormField(hint: "سعر الوجبة", icon: Icons.attach_money, isNumber: true, controller: priceController),
                const SizedBox(height: 15),

                // فئة الوجبة
                if (_selectedCategory == 'الكل')
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: DropdownButtonFormField<String>(
                      value: _categories.sublist(1).contains(sheetSelectedCategory) ? sheetSelectedCategory : null,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.category, color: AppColors.primaryBlue),
                        filled: true,
                        fillColor: AppColors.fieldBackground,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none),
                      ),
                      dropdownColor: AppColors.fieldBackground,
                      hint: const Text("اختر الفئة", style: TextStyle(color: Colors.white24)),
                      items: _categories.sublist(1).map((String category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category, style: const TextStyle(color: Colors.white)),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setStateSheet(() {
                          if (newValue != null) {
                            sheetSelectedCategory = newValue;
                          }
                        });
                      },
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: TextFormField(
                      initialValue: sheetSelectedCategory,
                      readOnly: true,
                      style: const TextStyle(color: Colors.white70),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.category, color: AppColors.primaryBlue),
                        filled: true,
                        fillColor: AppColors.fieldBackground,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none),
                      ),
                    ),
                  ),

                // الوصف
                _buildFormField(hint: "وصف الوجبة", icon: Icons.description, isMultiLine: true, controller: descController),
                const SizedBox(height: 25),

                // زر التأكيد
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    onPressed: () {
                      if (nameController.text.trim().isEmpty || priceController.text.trim().isEmpty) return;
                      // إذا كانت الفئة المفضلة للكل ولم يتم اختيار فئة معينة، يمكننا تجاهل الإضافة أو تعيين أول فئة افتراضية.
                      if (sheetSelectedCategory.isEmpty) {
                        if (_categories.length > 1) {
                          sheetSelectedCategory = _categories[1];
                        } else {
                          return; // لا نستطيع الإضافة بدون فئة
                        }
                      }

                      setState(() {
                        if (isEdit && mealToEdit != null) {
                          mealToEdit!['name'] = nameController.text.trim();
                          mealToEdit!['price'] = double.tryParse(priceController.text.trim()) ?? 0.0;
                          mealToEdit!['description'] = descController.text.trim();
                          mealToEdit!['category'] = sheetSelectedCategory;
                          if (selectedImage != null) {
                            mealToEdit!['imagePath'] = selectedImage!.path;
                          }
                        } else {
                          _allMeals.add({
                            'name': nameController.text.trim(),
                            'price': double.tryParse(priceController.text.trim()) ?? 0.0,
                            'category': sheetSelectedCategory,
                            'description': descController.text.trim(),
                            if (selectedImage != null) 'imagePath': selectedImage!.path,
                          });
                        }
                      });
                      Navigator.pop(context);
                    },
                    child: Text(isEdit ? "تعديل البيانات" : "تأكيد",
                        style: const TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
          },
        );
      },
    );
  }

  Widget _buildFormField({required String hint, required IconData icon, bool isNumber = false, bool isMultiLine = false, TextEditingController? controller}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : (isMultiLine ? TextInputType.multiline : TextInputType.text),
      maxLines: isMultiLine ? 3 : 1,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white24),
        prefixIcon: isMultiLine ? Padding(
          padding: const EdgeInsets.only(bottom: 40),
          child: Icon(icon, color: AppColors.primaryBlue),
        ) : Icon(icon, color: AppColors.primaryBlue),
        filled: true,
        fillColor: AppColors.fieldBackground,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
      ),
    );
  }
}