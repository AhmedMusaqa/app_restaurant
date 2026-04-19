// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:res_app/features/profile/contrller/profile_controller.dart';
// import 'package:res_app/core/constants/app_colors.dart';
// import 'package:res_app/core/routes/app_routes.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // استدعاء الكنترولر
//     final controller = Get.put(ProfileController());

//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         title: const Text('My Profile', style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: Container(
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
//           ),
//         ),
//         // استخدام Obx لمراقبة التغيرات في الحالة
//         child: Obx(() {
//           if (controller.isLoading.value) {
//             return const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue));
//           }

//           final user = controller.user.value;
//           if (user == null) {
//             return const Center(child: Text("لا توجد بيانات", style: TextStyle(color: Colors.white)));
//           }

//           return Padding(
//             padding: const EdgeInsets.fromLTRB(20, 120, 20, 20),
//             child: Column(
//               children: [
//                 _buildAvatar(user.profileImage),
//                 const SizedBox(height: 30),
//                 _buildProfileCard(Icons.person, 'الاسم الشخصي', user.name),
//                 _buildProfileCard(Icons.email, 'البريد الإلكتروني', user.email),
//                 _buildProfileCard(Icons.phone, 'رقم الهاتف', user.phone),
                
//                 // عرض اسم المطعم إذا وجد
// // عرض اسم المطعم إذا وجد
// if (user.restaurant != null)
//   _buildProfileCard(Icons.store, 'اسم المطعم', user.restaurant?.name ?? 'لا يوجد اسم'),

//                 const Spacer(),
//                 _buildEditButton(context, user),
//               ],
//             ),
//           );
//         }),
//       ),
//     );
//   }

//   // ويدجت الصورة الشخصية
//   Widget _buildAvatar(String? imageUrl) {
//     return Stack(
//       alignment: Alignment.bottomRight,
//       children: [
//         CircleAvatar(
//           radius: 60,
//           backgroundColor: AppColors.fieldBackground,
//           backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
//           child: imageUrl == null
//               ? const Icon(Icons.person, size: 60, color: AppColors.primaryBlue)
//               : null,
//         ),
//         const CircleAvatar(
//           backgroundColor: AppColors.primaryBlue,
//           radius: 18,
//           child: Icon(Icons.check, size: 18, color: Colors.white),
//         ),
//       ],
//     );
//   }

//   // ويدجت الكارت
//   Widget _buildProfileCard(IconData icon, String label, String value) {
//     return Card(
//       color: AppColors.fieldBackground,
//       margin: const EdgeInsets.only(bottom: 15),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: Icon(icon, color: AppColors.primaryBlue),
//         title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.white54)),
//         subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
//       ),
//     );
//   }

//   // زر التعديل
//   Widget _buildEditButton(BuildContext context, user) {
//     return SizedBox(
//       width: double.infinity,
//       height: 55,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primaryBlue,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//         onPressed: () => Get.toNamed(AppRoutes.editProfile, arguments: user),
//         child: const Text('Edit Profile', style: TextStyle(color: Colors.white, fontSize: 16)),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:res_app/features/profile/contrller/profile_controller.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // استدعاء الكنترولر
    final controller = Get.put(ProfileController());

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        // استخدام Obx لمراقبة التغيرات في الحالة
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue));
          }

          final user = controller.user.value;
          if (user == null) {
            return const Center(child: Text("لا توجد بيانات", style: TextStyle(color: Colors.white)));
          }

          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 120, 20, 20),
            child: Column(
              children: [
                _buildAvatar(user.logoUrl),
                const SizedBox(height: 30),
                _buildProfileCard(Icons.person, 'الاسم الشخصي', user.name),
                _buildProfileCard(Icons.email, 'البريد الإلكتروني', user.email),
                _buildProfileCard(Icons.phone, 'رقم الهاتف', user.phone),
                
                // عرض اسم المطعم إذا وجد
                if (user.restaurantName != null)
                  _buildProfileCard(Icons.store, 'اسم المطعم', user.restaurantName!),

                const Spacer(),
                _buildEditButton(context, user),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ويدجت الصورة الشخصية
  Widget _buildAvatar(String? imageUrl) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: 60,
          backgroundColor: AppColors.fieldBackground,
          backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
          child: imageUrl == null
              ? const Icon(Icons.person, size: 60, color: AppColors.primaryBlue)
              : null,
        ),
        const CircleAvatar(
          backgroundColor: AppColors.primaryBlue,
          radius: 18,
          child: Icon(Icons.check, size: 18, color: Colors.white),
        ),
      ],
    );
  }

  // ويدجت الكارت
  Widget _buildProfileCard(IconData icon, String label, String value) {
    return Card(
      color: AppColors.fieldBackground,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primaryBlue),
        title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.white54)),
        subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  // زر التعديل
  Widget _buildEditButton(BuildContext context, user) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () => Get.toNamed(AppRoutes.editProfile, arguments: user),
        child: const Text('Edit Profile', style: TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }
}