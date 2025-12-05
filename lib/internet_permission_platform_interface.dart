import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'internet_permission_method_channel.dart';

/// Platform interface for Internet Permission plugin
abstract class InternetPermissionPlatform extends PlatformInterface {
  InternetPermissionPlatform() : super(token: _token);

  static final Object _token = Object();

  static InternetPermissionPlatform _instance =
      InternetPermissionMethodChannel();

  /// The default instance of [InternetPermissionPlatform] to use.
  static InternetPermissionPlatform get instance => _instance;

  /// Platform-specific plugins should set this with their own platform-specific
  /// class that extends [InternetPermissionPlatform] when they register themselves.
  static set instance(InternetPermissionPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Check if internet permission is granted
  Future<bool> hasInternetPermission() {
    throw UnimplementedError(
        'hasInternetPermission() has not been implemented.');
  }

  /// Request internet permission (Android specific)
  Future<bool> requestInternetPermission() {
    throw UnimplementedError(
        'requestInternetPermission() has not been implemented.');
  }

  /// Check if device is connected to internet
  Future<bool> isConnected() {
    throw UnimplementedError('isConnected() has not been implemented.');
  }

  /// Get internet connection type (wifi, mobile, none)
  Future<String> getConnectionType() {
    throw UnimplementedError('getConnectionType() has not been implemented.');
  }

  /// Get platform version
  Future<String?> getPlatformVersion() {
    throw UnimplementedError('getPlatformVersion() has not been implemented.');
  }
}
