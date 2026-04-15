import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';
import 'package:res_app/features/home/ui/widgets/custom_drawer.dart';
import '../logic/menu_cubit.dart';

class MenuManagementScreen extends StatefulWidget {
  const MenuManagementScreen({super.key});

  @override
  State<MenuManagementScreen> createState() => _MenuManagementScreenState();
}

class _MenuManagementScreenState extends State<MenuManagementScreen> {
  @override
  void initState() {
    super.initState();
    context.read<MenuCubit>().fetchMenu();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('إدارة المنيو', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      floatingActionButton: FloatingActionButton(
      backgroundColor: AppColors.primaryBlue,
      onPressed: () {
      // هذا هو السطر الذي ينقلك لصفحة الإضافة
      Navigator.pushNamed(context, AppRoutes.addEditOption);
      },
  child: const Icon(Icons.add, color: Colors.white),
),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: BlocBuilder<MenuCubit, MenuState>(
          builder: (context, state) {
            if (state is MenuLoading) return const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue));
            if (state is MenuLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
                itemCount: state.meals.length,
                itemBuilder: (context, index) {
                  final meal = state.meals[index];
                  return Card(
                    color: AppColors.fieldBackground,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: ListTile(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.customization, arguments: meal.name),
                      leading: CircleAvatar(
                        backgroundColor: Colors.white10,
                        backgroundImage: meal.imageUrl != null ? NetworkImage(meal.imageUrl!) : null,
                        child: meal.imageUrl == null ? const Icon(Icons.fastfood, color: AppColors.primaryBlue) : null,
                      ),
                      title: Text(meal.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text("${meal.price} USD", style: const TextStyle(color: Colors.greenAccent)),
                      trailing: Switch(
                        activeColor: AppColors.primaryBlue,
                        value: meal.isAvailable,
                        onChanged: (val) => context.read<MenuCubit>().toggleAvailability(meal.id, val),
                      ),
                    ),
                  );
                },
              );
            }
            return const Center(child: Text("لا توجد وجبات حالياً", style: TextStyle(color: Colors.white60)));
          },
        ),
      ),
    );
  }
}