import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'internet_permission_platform_interface.dart';

/// An implementation of [InternetPermissionPlatform] that uses method channels.
class InternetPermissionMethodChannel extends InternetPermissionPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('internet_permission');

  @override
  Future<String?> getPlatformVersion() async {
    final version =
        await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  @override
  Future<bool> hasInternetPermission() async {
    try {
      final result =
          await methodChannel.invokeMethod<bool>('hasInternetPermission');
      return result ?? false;
    } on PlatformException catch (e) {
      debugPrint('Failed to check internet permission: ${e.message}');
      return false;
    }
  }

  @override
  Future<bool> requestInternetPermission() async {
    try {
      final result =
          await methodChannel.invokeMethod<bool>('requestInternetPermission');
      return result ?? false;
    } on PlatformException catch (e) {
      debugPrint('Failed to request internet permission: ${e.message}');
      return false;
    }
  }

  @override
  Future<bool> isConnected() async {
    try {
      final result = await methodChannel.invokeMethod<bool>('isConnected');
      return result ?? false;
    } on PlatformException catch (e) {
      debugPrint('Failed to check connection: ${e.message}');
      return false;
    }
  }

  @override
  Future<String> getConnectionType() async {
    try {
      final result =
          await methodChannel.invokeMethod<String>('getConnectionType');
      return result ?? 'none';
    } on PlatformException catch (e) {
      debugPrint('Failed to get connection type: ${e.message}');
      return 'none';
    }
  }
}
