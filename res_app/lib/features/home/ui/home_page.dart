import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/features/menu/logic/menu_controller.dart' as menu_logic;
import 'package:res_app/features/menu/ui/add_meal_page.dart';
import 'widgets/custom_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final menu_logic.MenuController menuController = Get.put(menu_logic.MenuController());
  bool _isRestaurantOpen = true;
  String _selectedFilter = 'الجديدة';
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBottom,
      extendBodyBehindAppBar: true,
      drawer: const CustomDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const AddMealPage()),
        backgroundColor: AppColors.primaryBlue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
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
                    _buildOrderFilterButtons(),
                    const SizedBox(height: 30),
                    _buildCategoriesScrollbar(),
                    const SizedBox(height: 20),
                    _buildMenuHeader(),
                    const SizedBox(height: 15),
                    _buildMealList(),
                    const SizedBox(height: 80), 
                  ],
                ),
              ),
            ),
          ],
        ),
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
            Text("مطعم النخبة", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            Text("أهلاً بك مجدداً يا مدير", style: TextStyle(color: Colors.white54, fontSize: 14)),
          ],
        ),
        Row(
          children: [
            Text(_isRestaurantOpen ? "مفتوح" : "مغلق", 
              style: TextStyle(color: _isRestaurantOpen ? Colors.greenAccent : Colors.redAccent, fontWeight: FontWeight.bold)),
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

  Widget _buildOrderFilterButtons() {
    return Row(
      children: ['الجديدة', 'الكل', 'قيد التحضير'].map((title) {
        bool isSelected = _selectedFilter == title;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedFilter = title),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryBlue : AppColors.fieldBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(title, style: TextStyle(color: isSelected ? Colors.white : Colors.white60, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCategoriesScrollbar() {
    return Obx(() {
      if (menuController.isLoadingCategories.value) {
        return const SizedBox(height: 40, child: Center(child: CircularProgressIndicator()));
      }
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildCategoryItem("الكل", 0),
            ...menuController.categories.map((cat) => _buildCategoryItem(cat.name, cat.id)),
          ],
        ),
      );
    });
  }

  Widget _buildCategoryItem(String name, int id) {
    return Obx(() {
      bool isSelected = menuController.selectedCategoryId.value == id;
      return GestureDetector(
        onTap: () => menuController.selectCategory(id),
        child: Container(
          margin: const EdgeInsets.only(left: 10),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.accentPurple : AppColors.fieldBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isSelected ? Colors.white24 : Colors.transparent),
          ),
          child: Text(name, style: TextStyle(color: isSelected ? Colors.white : Colors.white60, fontSize: 13, fontWeight: FontWeight.bold)),
        ),
      );
    });
  }

  Widget _buildMenuHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("منيو المطعم", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        Obx(() => Text("${menuController.meals.length} وجبة", style: const TextStyle(color: Colors.white54, fontSize: 12))),
      ],
    );
  }

  Widget _buildMealList() {
    return Obx(() {
      if (menuController.isLoadingMeals.value) {
        return _buildShimmerList();
      }
      if (menuController.meals.isEmpty) {
        return const Center(child: Padding(
          padding: EdgeInsets.only(top: 50.0),
          child: Text("لا يوجد وجبات حالياً", style: TextStyle(color: Colors.white54)),
        ));
      }
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: menuController.meals.length,
        itemBuilder: (context, index) {
          final meal = menuController.meals[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.fieldBackground,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Builder(builder: (context) {
                    print('🔥 Attempting to load image URL: ${meal.imageUrl}');
                    return Image.network(
                      meal.imageUrl,
                      width: 80, height: 80,
                      fit: BoxFit.cover,
                      headers: const {
                        "Bypass-Tunnel-Reminder": "true",
                        "User-Agent": "PostmanRuntime/7.36.0" 
                      },
                      errorBuilder: (context, error, stackTrace) => const SizedBox(
                        width: 80, height: 80,
                        child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
                      ),
                    );
                  }),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.name,
                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(meal.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text("${meal.price} \$", style: const TextStyle(color: AppColors.primaryBlue, fontSize: 15, fontWeight: FontWeight.bold)),
                          if (meal.discountPrice != null) ...[
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "${meal.discountPrice} \$", 
                                style: const TextStyle(color: Colors.white38, fontSize: 12, decoration: TextDecoration.lineThrough),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SizedBox(
                      height: 35,
                      child: Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          value: meal.isAvailable,
                          activeColor: Colors.greenAccent,
                          onChanged: (val) => menuController.toggleAvailability(meal.id),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 22),
                          onPressed: () => menuController.deleteMeal(meal.id),
                        ),
                        const SizedBox(width: 12),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.edit_outlined, color: Colors.white38, size: 22),
                          onPressed: () => Get.to(() => AddMealPage(meal: meal)),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    });
  }

  Widget _buildShimmerList() {
    return Column(
      children: List.generate(3, (index) => Container(
        height: 100,
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(20)),
      )),
    );
  }
}