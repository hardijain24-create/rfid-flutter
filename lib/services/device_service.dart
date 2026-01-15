import '../api/http_client.dart';

class DeviceService {
  /// Check if device is alive / reachable
  static Future<bool> pingDevice(String deviceId) async {
    final res = await ApiClient.get("/devices/ping/$deviceId");
    return res.statusCode == 200;
  }

  /// Update Wi-Fi credentials for ESP8266 device
  static Future<void> updateWifi({
    required String deviceId,
    required String ssid,
    required String password,
  }) async {
    final response = await ApiClient.post(
      "/devices/$deviceId/wifi",
      body: {
        "wifi_ssid": ssid,
        "wifi_password": password,
      },
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update Wi-Fi");
    }
  }
}
