import 'package:get/get.dart';

import 'Extensions/Addon.dart';

class AddonManager extends GetxService {
  final List<Addon> addons = const [];

  T get<T extends Addon>() {
    for (final addon in addons) {
      if (addon is T) return addon;
    }
    throw UnsupportedError('Native add-ons are unavailable on Web.');
  }

  Addon? byId(String id) {
    for (final addon in addons) {
      if (addon.id == id) return addon;
    }
    return null;
  }

  Future<void> checkForUpdates() async {}
  Future<void> autoUpdate() async {}
}
