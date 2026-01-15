import '../api/http_client.dart';

class AuthService {
  static Future<bool> login(String email, String password) async {
    final response = await ApiClient.post(
      "/auth/login",
      body: {
        "email": email,
        "password": password,
      },
    );

    if (response.statusCode == 200) {
      // store token later
      return true;
    }
    return false;
  }
}