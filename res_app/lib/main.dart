import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// --- Imports for your Features ---
import 'core/routes/app_routes.dart';
import 'core/constants/app_colors.dart';
import 'features/orders/logic/orders_cubit.dart';
import 'features/reviews/logic/reviews_cubit.dart';
import 'features/auth/data/auth_service.dart'; // تأكد من المسار
import 'features/menu/data/menu_service.dart';
import 'features/menu/logic/menu_cubit.dart';
import 'features/menu/logic/category_cubit.dart';
import 'features/profile/logic/profile_cubit.dart';
import 'features/profile/logic/profile_service.dart';


void main() async {
  // 1. Ensure bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize local storage (GetStorage)
  await GetStorage.init();
  final box = GetStorage();

  // 3. 🔥 حقن التبعيات (Dependencies) لـ GetX لكي لا تظهر الشاشة الحمراء
  Get.put(AuthService()); 

  // 4. Determine Start Route based on Token presence
  String initialRoute = box.hasData('token') ? AppRoutes.home : AppRoutes.login;

  runApp(
    ProviderScope(
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => OrdersCubit()),
          BlocProvider(create: (context) => ReviewsCubit()),
          BlocProvider(create: (context) => MenuCubit(MenuService())),
          BlocProvider(create: (context) => CategoryCubit(MenuService())),
          BlocProvider(create: (context) => ProfileCubit(ProfileService())..fetchProfile()),
        ],
        child: RestaurantOwnerApp(startRoute: initialRoute),
      ),
    ),
  );
}

class RestaurantOwnerApp extends StatelessWidget {
  final String startRoute;
  const RestaurantOwnerApp({super.key, required this.startRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Restaurant Owner App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: AppColors.primaryBlue,
        scaffoldBackgroundColor: AppColors.backgroundBottom,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      initialRoute: startRoute,
      //getPages: AppRoutes.getPages, // إذا كنت تستخدم GetX Routing
      routes: AppRoutes.routes,     // إذا كنت تستخدم التوجيه العادي
    );
  }
}