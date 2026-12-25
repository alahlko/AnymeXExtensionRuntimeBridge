import 'package:flutter/material.dart';

import '../../Extensions/Addon.dart';
import 'Models/TorrentInfo.dart';

/// Type-compatible browser implementation for shared torrent UI. Browser
/// torrent serving is not available in Phase 1.
class TorrServerAddon extends Addon {
  @override
  String get id => 'torrserver';
  @override
  String get name => 'TorrServer';
  @override
  IconData get icon => Icons.cloud_download_rounded;

  String get version => '';
  bool get isRunning => false;
  dynamic get controller => null;
  TorrentInfo? get activeTorrent => null;
  TorrentFileStat? get activeFile => null;
  String? get activeHash => null;

  void setActiveFile(TorrentFileStat file) {}
  void switchStreamFile(int fileIndex) {}
  Future<TorrentInfo?> refreshActiveTorrent() async => null;
  Future<TorrentInfo> addForDownload({
    required String url,
    String? title,
    Duration timeout = const Duration(seconds: 30),
  }) async =>
      throw UnsupportedError('TorrServer is unavailable in a browser.');
  Future<dynamic> ensureStarted() async =>
      throw UnsupportedError('TorrServer is unavailable in a browser.');

  Future<String> startStream({
    required String url,
    String? title,
    String? category,
    String? poster,
    String? episode,
    int? preferredFileIndex,
  }) async =>
      throw UnsupportedError('TorrServer is unavailable in a browser.');

  Uri fileUrl(String hash, int fileIndex) =>
      throw UnsupportedError('TorrServer is unavailable in a browser.');
  Future<void> stopStream() async {}
  Future<void> release(String hash) async {}
  Future<void> stop() async {}

  @override
  Future<void> install() async =>
      throw UnsupportedError('TorrServer is unavailable in a browser.');
  @override
  Future<void> uninstall() async =>
      throw UnsupportedError('TorrServer is unavailable in a browser.');
  @override
  Future<void> update() async =>
      throw UnsupportedError('TorrServer is unavailable in a browser.');
  @override
  Future<bool> checkForUpdate() async => false;
  @override
  Future<bool> isInstalled() async => false;
}
