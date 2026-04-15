import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';

class ScheduledOrdersScreen extends StatelessWidget {
  const ScheduledOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('الطلبات المجدولة', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 110, 16, 16),
          itemCount: 4,
          itemBuilder: (context, index) {
            return Card(
              color: AppColors.fieldBackground,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                onTap: () => Navigator.pushNamed(context, AppRoutes.orderDetails),
                leading: const CircleAvatar(
                  backgroundColor: Colors.white10,
                  child: Icon(Icons.calendar_today, color: AppColors.primaryBlue, size: 20),
                ),
                title: Text("طلب مجدول #SCH-99$index", 
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: Text(
                  "موعد التنفيذ: ${DateFormat('MMM dd, hh:mm a').format(DateTime.now().add(const Duration(days: 1)))}",
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
                trailing: const Text("\$45.00", 
                  style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
              ),
            );
          },
        ),
      ),
    );
  }
}