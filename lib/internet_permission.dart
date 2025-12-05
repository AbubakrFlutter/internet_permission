library internet_permission;

export 'internet_permission_platform_interface.dart';
export 'internet_permission_method_channel.dart';

import 'internet_permission_platform_interface.dart';

/// Internet Permission Plugin
class InternetPermission {
  /// Get platform version
  Future<String?> getPlatformVersion() {
    return InternetPermissionPlatform.instance.getPlatformVersion();
  }

  /// Check if internet permission is granted
  Future<bool> hasInternetPermission() {
    return InternetPermissionPlatform.instance.hasInternetPermission();
  }

  /// Request internet permission (Android specific)
  Future<bool> requestInternetPermission() {
    return InternetPermissionPlatform.instance.requestInternetPermission();
  }

  /// Check if device is connected to internet
  Future<bool> isConnected() {
    return InternetPermissionPlatform.instance.isConnected();
  }

  /// Get internet connection type
  /// Returns: 'wifi', 'mobile', 'ethernet', 'vpn', or 'none'
  Future<String> getConnectionType() {
    return InternetPermissionPlatform.instance.getConnectionType();
  }
}
