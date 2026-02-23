import 'package:flutter/material.dart';

class Ressource {
  final String name;
  final int size; // in MB

  Ressource({required this.name, required this.size});
}

enum DownloadStatus { notDownloaded, downloading, downloaded }

class DownloadController extends ChangeNotifier {
  DownloadController(this.ressource);

  // DATA
  Ressource ressource;
  DownloadStatus _status = DownloadStatus
      .notDownloaded; // Remove final because the status need to be non-immutable
  double _progress = 0.0; // 0.0 → 1.0  //So is this progress

  // GETTERS
  DownloadStatus get status => _status;
  double get progress => _progress;

  // ACTIONS
  void startDownload() async {
    if (_status == DownloadStatus.downloading) return;

    // TODO
    // 1 – set status to downloading
    // 2 – Loop 10 times and increment the download progress (0 -> 0.1 -> 0.2 )
    //      - Wait 1 second :  await Future.delayed(const Duration(milliseconds: 1000));

    // 3 – set status to downloaded

    _status = DownloadStatus.downloading;
    notifyListeners();

    for (int i = 0; i < 10; i++) {
      await Future.delayed(const Duration(seconds: 1));
      _progress = (i + 1) / 10;
      notifyListeners();
    }

    _status = DownloadStatus.downloaded;
    notifyListeners();
  }

  // UI HELPERS
  String getProgressText() {
    if (status == DownloadStatus.downloading) {
      return "${(progress * 100).toStringAsFixed(1)}% completed - ${(progress * ressource.size).toStringAsFixed(1)} of ${ressource.size} MB";
    } else if (status == DownloadStatus.downloaded) {
      return "100.0% completed - ${ressource.size}.0 of ${ressource.size} MB";
    }
    return "";
  }

  IconData getIcon() {
    switch (status) {
      case DownloadStatus.notDownloaded:
        return Icons.download;
      case DownloadStatus.downloading:
        return Icons.downloading;
      case DownloadStatus.downloaded:
        return Icons.folder;
    }
  }

  void handleIconTap() {
    if (status == DownloadStatus.notDownloaded) {
      startDownload();
    }
  }
}
