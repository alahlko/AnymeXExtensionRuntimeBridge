enum BridgeType { jni, sidecar }

/// Native extension transports are unavailable in browser builds.
class BridgeDispatcher {
  static final BridgeDispatcher _instance = BridgeDispatcher._internal();
  factory BridgeDispatcher() => _instance;
  BridgeDispatcher._internal();

  BridgeType get mode => BridgeType.sidecar;
  bool get isInitialized => false;

  void setMode(BridgeType mode) {}

  Future<void> initialize(String bridgeJarPath) async {}

  Future<dynamic> invokeMethod(
    String method,
    Map<String, dynamic> args, {
    Duration timeout = const Duration(minutes: 2),
  }) async =>
      throw UnsupportedError('Native extension bridge is unavailable on Web.');

  Stream<dynamic> invokeStreamMethod(
    String method,
    Map<String, dynamic> args,
  ) =>
      Stream<dynamic>.error(
        UnsupportedError('Native extension bridge is unavailable on Web.'),
      );

  Future<bool> cancelRequest(String id) async => false;

  void dispose() {}

  Future<void> disposeAsync() async {}
}
