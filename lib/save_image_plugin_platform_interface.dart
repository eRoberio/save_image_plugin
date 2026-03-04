import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'save_image_plugin_method_channel.dart';

abstract class SaveImagePluginPlatform extends PlatformInterface {
  /// Constructs a SaveImagePluginPlatform.
  SaveImagePluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static SaveImagePluginPlatform _instance = MethodChannelSaveImagePlugin();

  /// The default instance of [SaveImagePluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelSaveImagePlugin].
  static SaveImagePluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SaveImagePluginPlatform] when
  /// they register themselves.
  static set instance(SaveImagePluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
