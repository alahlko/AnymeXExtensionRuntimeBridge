/// Browser-side shape of the native extension runtime path service.
///
/// Phase 1 has no browser extension runtime or filesystem. Calls fail clearly
/// instead of presenting native runtime storage as available.
class RuntimePaths {
  static final RuntimePaths _instance = RuntimePaths._internal();
  factory RuntimePaths() => _instance;
  RuntimePaths._internal();

  Never _unsupported() =>
      throw UnsupportedError('The extension runtime filesystem is unavailable in a browser.');

  dynamic get runtimeDir => _unsupported();
  dynamic get toolsDir => _unsupported();
  dynamic get extensionsDir => _unsupported();
  dynamic get bridgePath => _unsupported();
  dynamic get jreDir => _unsupported();
  dynamic get dex2jarPath => _unsupported();
  Future<String?> get javaExecutablePath async => null;
}
