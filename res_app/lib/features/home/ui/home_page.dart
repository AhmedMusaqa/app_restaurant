import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';
import 'package:res_app/features/menu/logic/menu_cubit.dart';
import 'package:res_app/features/menu/logic/category_cubit.dart';
import 'package:res_app/features/menu/data/models/category_model.dart';
import 'widgets/custom_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Fetch real meals and categories from API on startup
    context.read<MenuCubit>().fetchMenu();
    context.read<CategoryCubit>().fetchCategories();
  }

  bool _isRestaurantOpen = true;
  String _selectedOrderTab = 'الطلبات الجديدة';
  dynamic _selectedCategoryId; // null means 'All'
  int get newOrdersCount => _dummyOrders.where((o) => o['status'] == 'الطلبات الجديدة').length;

  final List<String> _orderTabs = [
    'الطلبات الجديدة',
    'طلبات قيد التنفيذ',
    'طلبات جاهزة',
    'جميع الطلبات'
  ];

  // Dummy data for orders remains for now until OrdersCubit is ready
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
    // ... other dummy orders ...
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
        onPressed: () => Navigator.pushNamed(context, AppRoutes.addMeal),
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
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        List<dynamic> categories = [];
        
        if (state is CategoryLoading) {
          return const SizedBox(
            height: 40,
            child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primaryBlue)),
          );
        }

        if (state is CategoryLoaded) {
          categories = state.categories;
        } else if (state is CategoryActionLoading) {
          categories = state.categories;
        }

        final List<Map<String, dynamic>> items = [
          {'id': null, 'name': 'الكل'},
          ...categories.map((c) => {'id': c.id, 'name': c.name}),
        ];

        return SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              final id = item['id'];
              final name = item['name'];
              bool isSelected = _selectedCategoryId == id;
              
              return GestureDetector(
                onTap: () => setState(() => _selectedCategoryId = id),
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
                      name,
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
      },
    );
  }

  Widget _buildMenuHeader() {
    return const Text("منيو المطعم",
        style: TextStyle(
            color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold));
  }

  Widget _buildMenuGrid() {
    return BlocBuilder<MenuCubit, MenuState>(
      builder: (context, state) {
        if (state is MenuLoading) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryBlue));
        }

        List<MealModel> meals = [];
        if (state is MenuLoaded) {
          meals = state.meals;
        } else if (state is MenuActionLoading) {
          meals = state.meals;
        }

        if (meals.isEmpty) {
          return const Center(
              child: Text("لا توجد وجبات حالياً",
                  style: TextStyle(color: Colors.white54, fontSize: 13)));
        }

        // Apply local filtering by category
        if (_selectedCategoryId != null) {
          meals = meals.where((m) => m.mealCategoryId == _selectedCategoryId).toList();
        }

        if (meals.isEmpty) {
          return const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text("لا توجد وجبات في هذا الصنف",
                    style: TextStyle(color: Colors.white54, fontSize: 13)),
              ));
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: meals.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final meal = meals[index];
            return _buildMealItem(meal);
          },
        );
      },
    );
  }

  Widget _buildMealItem(MealModel meal) {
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
                  ),
                  child: meal.imageUrl != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12)),
                          child: Image.network(
                            meal.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Icon(
                                Icons.fastfood,
                                color: Colors.white24,
                                size: 30),
                          ),
                        )
                      : Icon(Icons.fastfood,
                          color: Colors.white24, size: 30),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(meal.name,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text("${meal.price.toStringAsFixed(2)} \$",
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
              icon: Icon(Icons.more_vert, color: Colors.white70, size: 18),
              color: AppColors.fieldBackground,
              onSelected: (value) {
                if (value == 'edit') {
                  Navigator.pushNamed(context, AppRoutes.editMeal,
                      arguments: meal);
                } else if (value == 'delete') {
                  context.read<MenuCubit>().deleteMeal(meal.id);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit, color: Colors.orangeAccent, size: 18),
                      const SizedBox(width: 8),
                      const Text('تعديل', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, color: Colors.redAccent, size: 18),
                      const SizedBox(width: 8),
                      const Text('حذف', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}