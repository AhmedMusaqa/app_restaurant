class Endpoints {
  // ⚠️ استبدل هذا بالرابط المتغير من Cloudflare Tunnel
  static const String baseUrl =
      "https://biggest-varying-virgin-elegant.trycloudflare.com/api";

  // Auth
  static const String login = "$baseUrl/auth/login";
  static const String logout = "$baseUrl/logout";

  // Restaurant
  static const String orders = "$baseUrl/owner/orders";

  static const String getProfile = "$baseUrl/v1/profile";
  static const String updateProfile = "$baseUrl/v1/profile/update";

  // Menu & Categories
  static const String categories = "$baseUrl/v1/categories";
  static const String meals = "$baseUrl/v1/meals";
}
