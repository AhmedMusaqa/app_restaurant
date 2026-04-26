// class Endpoints {
//   // ⚠️ استبدل هذا بالرابط المتغير من Cloudflare Tunnel
//   static const String baseUrl = "https://rail-richmond-society-soul.trycloudflare.com/api";

//   // Auth
//   static const String login = "$baseUrl/auth/login";
//   static const String logout = "$baseUrl/logout";

//   // Restaurant
//   static const String orders = "$baseUrl/owner/orders";

//   static const String getprofile = "$baseUrl/auth/getProfile";
// }
class Endpoints {
  // ⚠️ استبدل هذا بالرابط المتغير من Cloudflare Tunnel
  static const String baseUrl =
      "https://suspected-common-actors-objects.trycloudflare.com/api";

  // Auth
  static const String login = "$baseUrl/auth/login";
  static const String logout = "$baseUrl/logout";

  // Restaurant
  static const String orders = "$baseUrl/owner/orders";

  // Profile
  static const String getProfile = "$baseUrl/v1/profile";
  static const String updateProfile = "$baseUrl/v1/profile/update";
  static const String toggleRestaurantStatus = "$baseUrl/v1/profile/toggle-restaurant-status";

  // ─── Meals ────────────────────────────────────────────────────────────────
  /// GET  /v1/meals          — list all meals for the authenticated restaurant
  /// POST /v1/meals          — create a new meal (multipart/form-data)
  static const String meals = "$baseUrl/v1/meals";

  /// POST /v1/meals/{id}     — update a meal (multipart/form-data, _method=PUT)
  /// DELETE /v1/meals/{id}   — delete a meal
  static String mealById(dynamic id) => "$baseUrl/v1/meals/$id";

  /// PATCH /v1/meals/{id}/toggle-availability
  static String toggleMealAvailability(dynamic id) =>
      "$baseUrl/v1/meals/$id/toggle-availability";

  // ─── Categories ────────────────────────────────────────────────────────────
  /// GET /v1/categories — list meal categories
  static const String categories = "$baseUrl/v1/categories";
}
