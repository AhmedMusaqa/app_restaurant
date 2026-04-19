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
      "https://suburban-fur-buyer-app.trycloudflare.com/api";

  // Auth
  static const String login = "$baseUrl/auth/login";
  static const String logout = "$baseUrl/logout";

  // Restaurant
  static const String orders = "$baseUrl/owner/orders";

  static const String getProfile = "$baseUrl/v1/profile";
  static const String updateProfile = "$baseUrl/v1/profile/update";
}
