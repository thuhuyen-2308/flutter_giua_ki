
class AuthData {
  static String userName = '';
  static String email = '';
  static String password = '';
  
  static bool get isRegistered => email.isNotEmpty;
}