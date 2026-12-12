import 'package:flutter/foundation.dart';
import '../services/database_service.dart';
import '../services/scanner_service.dart';


class ScanViewModel extends ChangeNotifier {
  List<ScanResult> _results = [];
  String _status = 'Prêt';
  bool _isLoading = false;

  List<ScanResult> get results => _results;
  String get status => _status;
  bool get isLoading => _isLoading;
  bool _databaseUpdated = false;
  bool get databaseUpdated => _databaseUpdated;

  Future<void> updateDatabase() async {
    _isLoading = true;
    _status = 'Mise à jour en cours...';
    notifyListeners();
    final (count, msg) = await DatabaseService.updateSignatures();
    _isLoading = false;
    _status = '$msg — $count signatures disponibles';
    notifyListeners();
    _databaseUpdated = true;
    notifyListeners();
  }

  Future<void> startScan(String folderPath) async {
    _isLoading = true;
    _status = 'Scan en cours...';
    notifyListeners();
    _results = await ScannerService.scanFolder(folderPath);
    _isLoading = false;
    final vulnCount = _results.where((r) => r.isVulnerable).length;
    _status = 'Terminé — ${_results.length} analysés, $vulnCount vulnérable(s)';
    notifyListeners();
  }
}

