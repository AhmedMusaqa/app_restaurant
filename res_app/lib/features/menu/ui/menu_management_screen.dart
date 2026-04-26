import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';
import 'package:res_app/features/home/ui/widgets/custom_drawer.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';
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
      // ── FAB: now navigates to the real AddEditMealScreen ──────────────
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryBlue,
        onPressed: () async {
          await Navigator.pushNamed(context, AppRoutes.addMeal);
          // Refresh list after returning from add screen
          if (mounted) context.read<MenuCubit>().fetchMenu();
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
            if (state is MenuLoading) {
              return const Center(
                  child: CircularProgressIndicator(color: AppColors.primaryBlue));
            }

            if (state is MenuActionLoading) {
              // Show spinner overlay while an add/edit/delete is in flight
              return Stack(children: [
                _buildList(context, state.meals),
                const Center(
                    child: CircularProgressIndicator(
                        color: AppColors.primaryBlue)),
              ]);
            }

            if (state is MenuLoaded) {
              return _buildList(context, state.meals);
            }

            if (state is MenuError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.redAccent, size: 48),
                    const SizedBox(height: 12),
                    Text(state.message,
                        style: const TextStyle(color: Colors.white60),
                        textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue),
                      onPressed: () => context.read<MenuCubit>().fetchMenu(),
                      child: const Text('إعادة المحاولة',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
            }

            // MenuEmpty or MenuInitial
            return const Center(
                child: Text('لا توجد وجبات حالياً',
                    style: TextStyle(color: Colors.white60)));
          },
        ),
      ),
    );
  }

  // ─────────────────────── Meal list ──────────────────────────────────────

  Widget _buildList(BuildContext context, List<MealModel> meals) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 100, 16, 80),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];
        return Card(
          color: AppColors.fieldBackground,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            onTap: () async {
              await Navigator.pushNamed(context, AppRoutes.editMeal,
                  arguments: meal);
              if (mounted) context.read<MenuCubit>().fetchMenu();
            },
            // ── Image avatar with graceful fallback ───────────────────────
            leading: _buildMealAvatar(meal.imageUrl),
            title: Text(meal.name,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${meal.price.toStringAsFixed(2)} USD',
                    style: const TextStyle(color: Colors.greenAccent)),
                if (meal.description.isNotEmpty)
                  Text(meal.description,
                      style: const TextStyle(
                          color: Colors.white54, fontSize: 11),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Switch(
                  activeColor: AppColors.primaryBlue,
                  value: meal.isAvailable,
                  onChanged: (val) =>
                      context.read<MenuCubit>().toggleAvailability(meal.id, val),
                ),
                // Delete button
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  onPressed: () => _confirmDelete(context, meal),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ─────────────────────── Image helpers ──────────────────────────────────

  Widget _buildMealAvatar(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return const CircleAvatar(
        backgroundColor: Colors.white10,
        child: Icon(Icons.fastfood, color: AppColors.primaryBlue),
      );
    }

    return CircleAvatar(
      backgroundColor: Colors.white10,
      child: ClipOval(
        child: Image.network(
          imageUrl,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          // Show icon while loading
          loadingBuilder: (_, child, progress) => progress == null
              ? child
              : const Icon(Icons.fastfood, color: AppColors.primaryBlue),
          // Show icon on error (broken URL, 404, etc.)
          errorBuilder: (_, __, ___) =>
              const Icon(Icons.fastfood, color: AppColors.primaryBlue),
        ),
      ),
    );
  }

  // ─────────────────────── Delete confirm ─────────────────────────────────

  void _confirmDelete(BuildContext context, MealModel meal) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1E1032),
        title: const Text('حذف الوجبة', style: TextStyle(color: Colors.white)),
        content: Text(
          'هل أنت متأكد من حذف "${meal.name}"؟ لا يمكن التراجع.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style:
                ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              Navigator.pop(context);
              context.read<MenuCubit>().deleteMeal(meal.id);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}