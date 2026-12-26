import 'dart:io';

import 'package:http/http.dart' as http_lib;
import 'package:isar_community/isar.dart';

import 'Settings/KvStore.dart';

typedef GetDirectory = Future<Directory?> Function({
  String? subPath,
  bool useCustomPath,
  bool useSystemPath,
});

class BridgeContext {
  final Isar isar;
  final http_lib.Client? http;
  final GetDirectory getDirectory;

  const BridgeContext({
    required this.isar,
    this.http,
    required this.getDirectory,
  });
}

/// Browser-safe bridge surface. The extension execution service is supplied
/// by the Web runtime integration in a later phase; this implementation does
/// not claim to execute native extensions in a browser.
class AnymeXExtensionBridge {
  AnymeXExtensionBridge._();

  static KvStoreBackend? _browserKvStoreBackend;

  static late BridgeContext context;
  static bool get isInitialized => false;
  static List<CollectionSchema<dynamic>> get isarSchema => const [];
  static void Function(String log, bool show)? onLog;

  static Future<void> init({
    required GetDirectory getDirectory,
    http_lib.Client? http,
    Isar? isarInstance,
    String? projectName,
  }) async {}

  static void updateHttpClient(http_lib.Client client) {}

  static void configureBrowserStorage(KvStoreBackend backend) {
    _browserKvStoreBackend = backend;
    KvStore.registerBrowserBackend(backend);
  }

  static Future<void> setDns({
    required String mode,
    String? ip,
    String? url,
  }) async {}

  static void dispose() {
    final backend = _browserKvStoreBackend;
    if (backend != null) KvStore.clearBrowserBackend(backend);
    _browserKvStoreBackend = null;
  }
}
