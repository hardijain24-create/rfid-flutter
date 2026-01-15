class Device {
  final String deviceId;
  final String deviceType;
  final bool enabled;
  final String firmwareVersion;
  final String? wifiSsid;

  Device({
    required this.deviceId,
    required this.deviceType,
    required this.enabled,
    required this.firmwareVersion,
    this.wifiSsid,
  });

  /// Convert JSON → Device
  factory Device.fromJson(Map<String, dynamic> json) {
    return Device(
      deviceId: json['device_id'],
      deviceType: json['device_type'],
      enabled: json['enabled'] ?? true,
      firmwareVersion: json['firmware_version'] ?? 'unknown',
      wifiSsid: json['wifi_ssid'],
    );
  }

  /// Convert Device → JSON
  Map<String, dynamic> toJson() {
    return {
      'device_id': deviceId,
      'device_type': deviceType,
      'enabled': enabled,
      'firmware_version': firmwareVersion,
      'wifi_ssid': wifiSsid,
    };
  }
}