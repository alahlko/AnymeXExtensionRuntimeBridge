import 'package:get/get.dart';

import 'Extensions/Extensions.dart';
import 'Extensions/SourceMethods.dart';
import 'Models/Source.dart';
import 'Runtime/Bridge/BridgeDispatcher.dart';

/// Browser manager facade. Phase 1 keeps the shared extension screens and
/// contracts available; no native extension is reported as installed or run.
class ExtensionManager extends GetxController {
  static const Set<String> defaultSchemes = {
    'dar',
    'anymex',
    'sugoireads',
    'mangayomi',
    'cloudstreamrepo',
    'sora',
    'tachiyomi',
    'aniyomi',
    'anizen',
    'mihon',
    'lnreader',
    'kotatsu',
  };

  final managers = <Extension>[].obs;
  final disabledManagerIds = <String>{}.obs;
  final bridgeType = BridgeType.sidecar.obs;

  final installedAnimeExtensions = <Source>[].obs;
  final installedMangaExtensions = <Source>[].obs;
  final installedNovelExtensions = <Source>[].obs;
  final availableAnimeExtensions = <Source>[].obs;
  final availableMangaExtensions = <Source>[].obs;
  final availableNovelExtensions = <Source>[].obs;

  bool isManagerEnabled(String managerId) =>
      !disabledManagerIds.contains(managerId);

  Future<void> setManagerEnabled(String managerId, bool enabled) async {
    if (enabled) {
      disabledManagerIds.remove(managerId);
    } else {
      disabledManagerIds.add(managerId);
    }
  }

  Set<String> get supportedSchemes => defaultSchemes;
  static Set<String> get allSupportedSchemes => defaultSchemes;

  void setBridgeType(BridgeType type) {
    bridgeType.value = type;
  }

  Future<void> onRuntimeBridgeInitialization({
    bool force = false,
    Function(String managerId)? onManagerInitializing,
  }) async {}

  Future<void> refreshExtensions({bool refreshAvailableSource = false}) async {}

  Future<void> refreshManagerType(
    String managerId,
    ItemType type, {
    bool refreshAvailableSource = true,
    bool refreshInstalledSource = true,
  }) async {}

  T? find<T extends Extension>() {
    for (final manager in managers) {
      if (manager is T) return manager;
    }
    return null;
  }

  T get<T extends Extension>() =>
      find<T>() ?? (throw StateError('No browser extension manager for $T.'));

  Extension? findById(String id) {
    for (final manager in managers) {
      if (manager.id.toLowerCase() == id.toLowerCase() ||
          manager.name.toLowerCase() == id.toLowerCase()) {
        return manager;
      }
    }
    return null;
  }

  Future<void> addRepo(String url, ItemType type, String managerId) async {}

  Future<void> addRepos(
    List<String> urls,
    ItemType type,
    String managerId,
  ) async {}

  Future<void> removeRepo(Repo repo, ItemType type) async {}

  List<Repo> getAllRepos(ItemType type) => const [];

  Rx<List<Repo>> getReposRx(ItemType type, String managerId) =>
      Rx<List<Repo>>([]);

  Future<void> updateAll() async {}
}

Extension getSourceManager(Source source) =>
    throw UnsupportedError('Browser extension execution is not available.');

extension SourceExecution on Source {
  SourceMethods get methods => getSourceManager(this).createSourceMethods(this);

  String get extensionType => getSourceManager(this).id;
  String get managerIcon => getSourceManager(this).icon;

  Future<void> install() async => getSourceManager(this).installSource(this);
  Future<void> uninstall() async => getSourceManager(this).uninstallSource(this);
  Future<void> update() async => getSourceManager(this).updateSource(this);
  Future<void> cancelRequest(String token) async =>
      getSourceManager(this).cancelRequest(token);
}
