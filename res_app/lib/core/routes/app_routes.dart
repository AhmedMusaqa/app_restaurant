// import 'package:flutter/material.dart';
// import 'package:res_app/features/auth/ui/forgot_password_screen.dart';
// import 'package:res_app/features/auth/ui/verification_screen.dart';
// import 'package:res_app/features/home/ui/home_page.dart';
// import 'package:res_app/features/settings/about_screen.dart';
// import 'package:res_app/features/settings/account_settings_screen.dart';
// import 'package:res_app/features/settings/earnings_screen.dart';
// import 'package:res_app/features/settings/language_screen.dart';
// import 'package:res_app/features/settings/notification_settings_screen.dart';
// import 'package:res_app/features/settings/offers_screen.dart';
// import 'package:res_app/features/settings/privacy_terms_screen.dart';
// import 'package:res_app/features/settings/restaurant_settings_screen.dart';
// import 'package:res_app/features/settings/security_screen.dart';
// import 'package:res_app/features/settings/support_screen.dart';
// import 'package:res_app/features/auth/ui/login_screen.dart';
// import 'package:res_app/features/profile/ui/profile_screen.dart';
// import 'package:res_app/features/profile/ui/edit_profile_screen.dart';
// import 'package:res_app/features/profile/data/models/user_model.dart';
// import 'package:res_app/features/menu/ui/menu_management_screen.dart';
// import 'package:res_app/features/menu/ui/customization_management_screen.dart';
// import 'package:res_app/features/menu/ui/add_edit_option_screen.dart';
// import 'package:res_app/features/orders/ui/orders_dashboard_screen.dart';
// import 'package:res_app/features/orders/ui/order_details_screen.dart';
// import 'package:res_app/features/orders/ui/order_history_screen.dart';
// import 'package:res_app/features/orders/ui/scheduled_orders_screen.dart';
// import 'package:res_app/features/reviews/ui/reviews_list_screen.dart';

// class AppRoutes {
//   // Auth & Home
//   static const String login = '/';
//   static const String forgotPassword = '/forgot-password';
//   static const String verification = '/verification';
//   static const String home = '/home';

//   // Profile
//   static const String profile = '/profile';
//   static const String editProfile = '/edit-profile';

//   // Menu Features
//   static const String menu = '/menu';
//   static const String customization = '/customization';
//   static const String addEditOption = '/add-edit-option';

//   // Orders Features
//   static const String ordersDashboard = '/orders-dashboard';
//   static const String orderDetails = '/order-details';
//   static const String orderHistory = '/order-history';
//   static const String scheduledOrders = '/scheduled-orders';

//   // Settings & Others
//   static const String accountOverview = '/account-overview';
//   static const String notificationSettings = '/notification-settings';
//   static const String languageSettings = '/language-settings';
//   static const String earningsOverview = '/earnings-overview';
//   static const String contactSupport = '/contact-support';
//   static const String aboutScreen = '/about';

//   //reviews
//   static const String reviews = '/reviews';



//   static Map<String, WidgetBuilder> get routes => {
//         login: (context) => const LoginScreen(),
//         forgotPassword: (context) => const ForgotPasswordScreen(),
//         verification: (context) => const VerificationScreen(),
//         home: (context) => const HomePage(),

//         // Profile
//         profile: (context) => const ProfileScreen(),
//         editProfile: (context) {
//           final user = ModalRoute.of(context)!.settings.arguments as UserModel;
//           return EditProfileScreen(user: user);
//         },

//         // Menu
//         menu: (context) => const MenuManagementScreen(),
//         customization: (context) {
//           final mealName = ModalRoute.of(context)!.settings.arguments as String;
//           return CustomizationManagementScreen(mealName: mealName);
//         },
//         addEditOption: (context) => const AddEditOptionScreen(),

//         // Orders
//         ordersDashboard: (context) => const OrdersDashboardScreen(),
//         orderHistory: (context) => const OrderHistoryScreen(),
//         scheduledOrders: (context) => const ScheduledOrdersScreen(),
//         orderDetails: (context) {
//           final order = ModalRoute.of(context)!.settings.arguments;
//           return OrderDetailsScreen(order: order);
//         },

//         // Settings
//         accountOverview: (context) => const AccountSettingsScreen(),
//         notificationSettings: (context) => const NotificationSettingsScreen(),
//         languageSettings: (context) => const LanguageScreen(),
//         earningsOverview: (context) => const EarningsOverviewScreen(),
//         aboutScreen: (context) => const AboutScreen(),

//         reviews: (context) => const ReviewsListScreen(),
//       };
// }

import 'package:flutter/material.dart';
import 'package:res_app/features/settings/settings_screen.dart' as res_settings;
import 'package:res_app/features/restaurant/restaurant_info_screen.dart' as res_info;
import 'package:res_app/features/auth/ui/forgot_password_screen.dart';
import 'package:res_app/features/auth/ui/verification_screen.dart';
import 'package:res_app/features/home/ui/home_page.dart';
import 'package:res_app/features/settings/about_screen.dart';
import 'package:res_app/features/settings/account_settings_screen.dart';
import 'package:res_app/features/settings/earnings_screen.dart';
import 'package:res_app/features/settings/language_screen.dart';
import 'package:res_app/features/settings/notification_settings_screen.dart';
import 'package:res_app/features/settings/offers_screen.dart';
import 'package:res_app/features/settings/privacy_terms_screen.dart';
import 'package:res_app/features/settings/restaurant_settings_screen.dart';
import 'package:res_app/features/settings/security_screen.dart';
import 'package:res_app/features/settings/support_screen.dart';
import 'package:res_app/features/auth/ui/login_screen.dart';
import 'package:res_app/features/profile/ui/profile_screen.dart';
import 'package:res_app/features/profile/ui/edit_profile_screen.dart';
import 'package:res_app/features/profile/data/models/user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/features/menu/ui/menu_management_screen.dart';
import 'package:res_app/features/menu/ui/customization_management_screen.dart';
import 'package:res_app/features/menu/ui/add_edit_option_screen.dart';
import 'package:res_app/features/menu/ui/add_edit_meal_screen.dart';
import 'package:res_app/features/menu/logic/menu_cubit.dart';
import 'package:res_app/features/menu/data/menu_service.dart';
import 'package:res_app/features/menu/data/models/meal_model.dart';
import 'package:res_app/features/orders/ui/orders_dashboard_screen.dart';
import 'package:res_app/features/orders/ui/order_details_screen.dart';
import 'package:res_app/features/orders/ui/order_history_screen.dart';
import 'package:res_app/features/orders/ui/scheduled_orders_screen.dart';
import 'package:res_app/features/reviews/ui/reviews_list_screen.dart';
import 'package:res_app/features/menu/ui/category_management_screen.dart';

class AppRoutes {
  // Auth & Home
  static const String login = '/';
  static const String forgotPassword = '/forgot-password';
  static const String verification = '/verification';
  static const String home = '/home';

  // Profile
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';

  // Menu Features
  static const String menu          = '/menu';
  static const String customization = '/customization';
  static const String addEditOption = '/add-edit-option';
  static const String addMeal       = '/add-meal';
  static const String editMeal      = '/edit-meal';

  // Orders Features
  static const String ordersDashboard = '/orders-dashboard';
  static const String orderDetails = '/order-details';
  static const String orderHistory = '/order-history';
  static const String scheduledOrders = '/scheduled-orders';

  // Settings & Others
  static const String accountOverview = '/account-overview';
  static const String notificationSettings = '/notification-settings';
  static const String languageSettings = '/language-settings';
  static const String earningsOverview = '/earnings-overview';
  static const String contactSupport = '/contact-support';
  static const String aboutScreen = '/about';

  //reviews
  static const String reviews = '/reviews';

  // Categories
  static const String categories = '/categories';

  // New settings & info
  static const String settings = '/settings';
  static const String restaurantInfo = '/restaurant-info';

  static Map<String, WidgetBuilder> get routes => {
        login: (context) => const LoginScreen(),
        forgotPassword: (context) => const ForgotPasswordScreen(),
        verification: (context) => const VerificationScreen(),
        home: (context) => const HomePage(),

        // Profile
        profile: (context) => const ProfileScreen(),
        editProfile: (context) {
          final user = ModalRoute.of(context)!.settings.arguments as UserModel;
          return EditProfileScreen(user: user);
        },

        // Menu — MenuCubit is provided here so both the list AND the
        // add/edit screen share the same cubit instance
        menu: (context) => const MenuManagementScreen(),
        customization: (context) {
          final mealName = ModalRoute.of(context)!.settings.arguments as String;
          return CustomizationManagementScreen(mealName: mealName);
        },
        addEditOption: (context) => const AddEditOptionScreen(),
        // Add Meal — reuses the parent cubit via context.read inside the screen
        addMeal: (context) => const AddEditMealScreen(),
        // Edit Meal — pass a MealModel as the route argument
        editMeal: (context) {
          final meal = ModalRoute.of(context)!.settings.arguments as MealModel?;
          return AddEditMealScreen(meal: meal);
        },

        // Orders
        ordersDashboard: (context) => const OrdersDashboardScreen(),
        orderHistory: (context) => const OrderHistoryScreen(),
        scheduledOrders: (context) => const ScheduledOrdersScreen(),
        orderDetails: (context) {
          final order = ModalRoute.of(context)!.settings.arguments;
          return OrderDetailsScreen(order: order);
        },

        // Settings
        accountOverview: (context) => const AccountSettingsScreen(),
        notificationSettings: (context) => const NotificationSettingsScreen(),
        languageSettings: (context) => const LanguageScreen(),
        earningsOverview: (context) => const EarningsOverviewScreen(),
        aboutScreen: (context) => const AboutScreen(),
        settings: (context) => const res_settings.SettingsScreen(),

        // Restaurant Info
        restaurantInfo: (context) => const res_info.RestaurantInfoScreen(),

        reviews: (context) => const ReviewsListScreen(),

        // Categories
        categories: (context) => const CategoryManagementScreen(),
      };
}