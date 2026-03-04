import 'package:flutter_test/flutter_test.dart';
import 'package:save_image_plugin/save_image_plugin.dart';
import 'package:save_image_plugin/save_image_plugin_platform_interface.dart';
import 'package:save_image_plugin/save_image_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSaveImagePluginPlatform
    with MockPlatformInterfaceMixin
    implements SaveImagePluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final SaveImagePluginPlatform initialPlatform = SaveImagePluginPlatform.instance;

  test('$MethodChannelSaveImagePlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSaveImagePlugin>());
  });

  test('getPlatformVersion', () async {
    SaveImagePlugin saveImagePlugin = SaveImagePlugin();
    MockSaveImagePluginPlatform fakePlatform = MockSaveImagePluginPlatform();
    SaveImagePluginPlatform.instance = fakePlatform;

    expect(await saveImagePlugin.getPlatformVersion(), '42');
  });
}
