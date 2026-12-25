import 'dart:typed_data';

import 'package:get/get.dart';

import 'Runtime/Bridge/BridgeDispatcher.dart';

class WebRuntimeController extends GetxController {
  final status = 'Unavailable in browser'.obs;
  final downloadProgress = 0.0.obs;
  final sizeInfo = ''.obs;
  final isDownloading = false.obs;
  final isReady = false.obs;
  final error = ''.obs;
}

/// Keeps the shared UI API available while reporting the missing browser
/// runtime accurately. Browser extension execution is added separately.
class AnymeXRuntimeBridge {
  static final controller = WebRuntimeController();
  static final Map<String, String> cookiesMap = {};
  static final Map<String, String> userAgentMap = {};
  static Future<bool> Function(String url)? onSolveCloudflare;

  static bool get isSupportedPlatform => false;
  static String get installedVersion => '';
  static String get installedReleaseTitle => '';
  static bool get isPluginInstalled => false;

  static Future<void> loadMetadata() async {}
  static Future<dynamic> fetchChannelMetadata({bool isBeta = false}) async => null;
  static Future<void> setupRuntime({
    String? customDownloadUrl,
    bool force = false,
    String? localApkPath,
    bool isBeta = false,
  }) async {}

  static Future<bool> useLocalApk(String path) async => false;
  static Future<void> checkAndInitialize() async {}
  static Future<bool> isLoaded() async => false;
  static Future<bool> isLoadedFromStorage() async => false;
  static Future<void> setCookies(String url, String cookieString) async {}
  static Future<void> setUserAgent(String url, String userAgent) async {}
  static Future<void> cancelRequest(String token) async {}
  static Future<Uint8List?> getImageBytes(
    String sourceId,
    bool isAnime,
    String url,
  ) async =>
      null;
  static void setInstalledRelease(String version, String title) {}
}
