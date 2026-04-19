// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../data/models/user_model.dart';

// // This is the provider your ProfileScreen is looking for
// final profileProvider = FutureProvider<UserModel>((ref) async {
//   // Simulate fetching profile from an API
//   await Future.delayed(const Duration(seconds: 1));

//   return UserModel(
//     name: "John's Bistro",
//     email: "owner@bistro.com",
//     phone: "+1 234 567 890",
//     profileImage: null,
//   );
// });

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/user_model.dart';

// This is the provider your ProfileScreen is looking for
final profileProvider = FutureProvider<UserModel>((ref) async {
  // Simulate fetching profile from an API
  await Future.delayed(const Duration(seconds: 1));

  return UserModel(
    name: "John's Bistro",
    email: "owner@bistro.com",
    phone: "+1 234 567 890",
    logoUrl: null,
  );
});