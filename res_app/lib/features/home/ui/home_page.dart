import 'package:flutter/material.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'widgets/custom_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isRestaurantOpen = true;
  String _selectedFilter = 'الجديدة';
  
  // منطق الإدارة (التعديل والحذف)
  bool _isSelectionMode = false; 
  String _currentMode = ""; // "edit" أو "delete"
  List<int> _selectedItems = []; // تخزين العناصر المختارة

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBottom,
      extendBodyBehindAppBar: true,
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: Text(_isSelectionMode ? "تحديد الوجبات لـ $_currentMode" : "لوحة التحكم", 
          style: const TextStyle(color: Colors.white, fontSize: 18)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: _isSelectionMode ? [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.redAccent),
            onPressed: () => setState(() {
              _isSelectionMode = false;
              _selectedItems.clear();
            }),
          )
        ] : null,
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
                    _buildMenuHeader(),
                    const SizedBox(height: 15),
                    _buildMenuGrid(),
                    const SizedBox(height: 100), // مساحة للأزرار في الأسفل
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // أزرار التحكم مثبتة في الأسفل لسهولة الوصول
      bottomSheet: _buildActionButtons(),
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
        if (!_isSelectionMode) Row(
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

  Widget _buildMenuHeader() {
    return const Text("منيو المطعم", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold));
  }

  Widget _buildMenuGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 9,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) {
        bool isSelected = _selectedItems.contains(index);
        return GestureDetector(
          onTap: () {
            if (_isSelectionMode) {
              setState(() {
                isSelected ? _selectedItems.remove(index) : _selectedItems.add(index);
              });
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.fieldBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isSelected ? AppColors.primaryBlue : Colors.white10, width: isSelected ? 2 : 1),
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
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        ),
                        child: const Icon(Icons.fastfood, color: Colors.white24, size: 30),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("وجبة رقم $index", style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                          const Text("25.0 \$", style: TextStyle(color: AppColors.primaryBlue, fontSize: 10, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
                if (_isSelectionMode)
                  Positioned(
                    top: 5, right: 5,
                    child: Icon(
                      isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: isSelected ? AppColors.primaryBlue : Colors.white38,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButtons() {
    return Container(
      color: AppColors.backgroundBottom,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Row(
        children: _isSelectionMode ? [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _currentMode == "حذف" ? Colors.redAccent : AppColors.primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              onPressed: () {
                // هنا يتم تنفيذ الحذف أو التعديل الفعلي
                setState(() => _isSelectionMode = false);
              },
              child: Text("تأكيد $_currentMode (${_selectedItems.length})", style: const TextStyle(color: Colors.white)),
            ),
          ),
        ] : [
          _buildSingleAction("إضافة", Icons.add_circle_outline, Colors.greenAccent, _showAddMealSheet),
          _buildSingleAction("تعديل", Icons.edit_note, Colors.orangeAccent, () {
            setState(() { _isSelectionMode = true; _currentMode = "تعديل"; });
          }),
          _buildSingleAction("حذف", Icons.delete_outline, Colors.redAccent, () {
            setState(() { _isSelectionMode = true; _currentMode = "حذف"; });
          }),
        ],
      ),
    );
  }

  Widget _buildSingleAction(String title, IconData icon, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 4),
              Text(title, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddMealSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.backgroundBottom,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 20, left: 20, right: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("إضافة وجبة جديدة", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _buildDialogField("اسم الوجبة", Icons.restaurant),
            const SizedBox(height: 15),
            _buildDialogField("السعر", Icons.attach_money),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue),
                onPressed: () => Navigator.pop(context),
                child: const Text("حفظ الوجبة", style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDialogField(String hint, IconData icon) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white24),
        prefixIcon: Icon(icon, color: AppColors.primaryBlue),
        filled: true,
        fillColor: AppColors.fieldBackground,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }
}