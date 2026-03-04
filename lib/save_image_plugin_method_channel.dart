import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'save_image_plugin_platform_interface.dart';

/// An implementation of [SaveImagePluginPlatform] that uses method channels.
class MethodChannelSaveImagePlugin extends SaveImagePluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('save_image_plugin');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
