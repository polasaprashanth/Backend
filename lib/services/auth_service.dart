class AuthService {
  static String? email;

  static bool get isLoggedIn => email != null;

  static void login(String userEmail) {
    email = userEmail;
  }

  static void logout() {
    email = null;
  }
}
