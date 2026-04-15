import 'package:flutter/material.dart';
import 'package:res_app/core/constants/app_colors.dart';

class OrderDetailsScreen extends StatelessWidget {
  final dynamic order;
  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('تفاصيل الطلب', style: TextStyle(color: Colors.white)),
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
          padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSection("معلومات العميل", Icons.person, [
                const ListTile(
                  title: Text("أحمد خالد", style: TextStyle(color: Colors.white)),
                  subtitle: Text("+20 123 456 789", style: TextStyle(color: Colors.white60)),
                  leading: CircleAvatar(backgroundColor: AppColors.primaryBlue, child: Icon(Icons.person, color: Colors.white)),
                )
              ]),
              const SizedBox(height: 20),
              _buildSection("الأصناف المطلوبة", Icons.fastfood, [
                _buildOrderItem("2x Chicken Burger", "24.00", "Size: Large"),
              ]),
              const SizedBox(height: 20),
              _buildSummarySection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.fieldBackground, borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Icon(icon, color: AppColors.primaryBlue), const SizedBox(width: 8), Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]),
          const Divider(color: Colors.white10),
          ...children
        ],
      ),
    );
  }

  Widget _buildOrderItem(String name, String price, String sub) {
    return ListTile(
      title: Text(name, style: const TextStyle(color: Colors.white)),
      subtitle: Text(sub, style: const TextStyle(color: Colors.white60)),
      trailing: Text("\$$price", style: const TextStyle(color: Colors.white)),
    );
  }

  Widget _buildSummaryRow(String label, String val, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: bold ? Colors.white : Colors.white60, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(val, style: TextStyle(color: bold ? AppColors.primaryBlue : Colors.white, fontSize: bold ? 18 : 14)),
        ],
      ),
    );
  }

  Widget _buildSummarySection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.fieldBackground, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          _buildSummaryRow("إجمالي الأصناف", "\$45.00"),
          _buildSummaryRow("رسوم التوصيل", "\$5.00"),
          const Divider(color: Colors.white10),
          _buildSummaryRow("الإجمالي الكلي", "\$50.00", bold: true),
        ],
      ),
    );
  }
}