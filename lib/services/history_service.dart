import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/scan_history_entry.dart';

class HistoryService {
  static const _key = 'scan_history';

  Future<List<ScanHistoryEntry>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List;
    return list
        .map((e) => ScanHistoryEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> add(ScanHistoryEntry entry) async {
    final all = await load();
    all.insert(0, entry);
    if (all.length > 20) all.removeRange(20, all.length);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _key, jsonEncode(all.map((e) => e.toJson()).toList()));
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
