import 'package:flutter/foundation.dart';
import '../models/scan_history_entry.dart';
import '../services/database_service.dart';
import '../services/history_service.dart';
import '../services/scanner_service.dart';

String formatHistoryDate(DateTime d) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year} '
      '${two(d.hour)}:${two(d.minute)}';
}

class ScanViewModel extends ChangeNotifier {
  final HistoryService _historyService = HistoryService();

  bool isLoading = false;
  String status = 'Ready to scan';
  bool databaseUpdated = false;

  List<ScanResult> results = [];
  List<ScanHistoryEntry> history = [];

  ScanViewModel() {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      await DatabaseService.loadFromLocalStorage();
    } catch (_) {

    }
    try {
      history = await _historyService.load();
    } catch (_) {
      history = [];
    }
    databaseUpdated = true;
    status = 'Local signatures loaded — offline scan available';
    notifyListeners();
  }

  Future<void> updateDatabase() async {
    isLoading = true;
    status = 'Updating signatures from Supabase…';
    notifyListeners();

    try {
      final (_, message) = await DatabaseService.updateSignatures();
      databaseUpdated = true;
      status = message;
    } catch (_) {
      databaseUpdated = true;
      status = 'Offline: using locally saved signatures';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> startScan(String folderPath) async {
    isLoading = true;
    status = 'Scanning…';
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));

    results = await ScannerService.scanFolder(folderPath);

    for (final r in results) {
      await _historyService.add(ScanHistoryEntry(
        folderName: r.folderName,
        folderPath: r.folderPath,
        vulnerable: r.isVulnerable,
        matchedSoftware: r.matchedSignature?.softwareName,
        scannedAt: DateTime.now(),
      ));
    }
    history = await _historyService.load();

    final vulnCount = results.where((r) => r.isVulnerable).length;
    status = vulnCount == 0
        ? 'Scan complete: no vulnerable software detected.'
        : 'Scan complete: $vulnCount vulnerable software item(s) detected.';

    isLoading = false;
    notifyListeners();
  }

  Future<void> clearHistory() async {
    await _historyService.clear();
    history = [];
    notifyListeners();
  }

  int get totalScans => history.length;
  int get vulnerableCount => history.where((e) => e.vulnerable).length;
  int get safeCount => totalScans - vulnerableCount;

  String get lastScanLabel =>
      history.isEmpty ? '—' : formatHistoryDate(history.first.scannedAt);
}