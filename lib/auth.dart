// Simple in-memory auth storage
class SimpleAuth {
  static String? name;
  static String? email;
  static String? password;
  static String? jenisKendaraan;
  static String? plat;

  static void register({
    required String name,
    required String email,
    required String password,
    required String jenis,
    required String plat,
  }) {
    SimpleAuth.name = name.trim();
    SimpleAuth.email = email.trim();
    SimpleAuth.password = password;
    SimpleAuth.jenisKendaraan = jenis;
    SimpleAuth.plat = plat.trim();
  }

  static bool hasAccount() => email != null && password != null;

  static bool verify(String emailInput, String passwordInput) {
    return email == emailInput.trim() && password == passwordInput;
  }

  static void logout() {
    name = null;
    email = null;
    password = null;
    jenisKendaraan = null;
    plat = null;
  }
}
