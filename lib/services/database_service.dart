import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/signatures.dart';

class DatabaseService {
  static final SupabaseClient _client = Supabase.instance.client;
  static List<Signature> _localCache = [];

  static Future<void> _saveToLocalStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _localCache.map((sig) => sig.toJson()).toList();
    await prefs.setString('signatures_cache', jsonEncode(jsonList));
  }

  static Future<bool> loadFromLocalStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString('signatures_cache');
      if (jsonString != null) {
        final List<dynamic> jsonList = jsonDecode(jsonString);
        _localCache = jsonList.map((json) => Signature.fromJson(json)).toList();
        return _localCache.isNotEmpty;
      }
    } catch (e) {
      // Échec du chargement local
    }

    _loadDefaultSignatures();
    return _localCache.isNotEmpty;
  }

  static void _loadDefaultSignatures() {
    _localCache = [
      Signature(
        id: 'default-1',
        softwareName: 'Exemple : Ancien Logiciel Vulnérable',
        signatureHash: 'a1b2c3d4e5f67890',
        structurePattern: {
          'fichiers': ['program.exe', 'config.ini', 'readme.txt'],
          'dossiers': ['modules', 'docs']
        },
      ),
      Signature(
        id: 'default-2',
        softwareName: 'Exemple : Logiciel à mettre à jour',
        signatureHash: 'f6g7h8i9j0kl1234',
        structurePattern: {
          'fichiers': ['app.exe', 'lib/old_dll.dll'],
          'dossiers': ['data']
        },
      ),
    ];
  }

  static Future<(int, String)> updateSignatures() async {
    try {
      final response = await _client.from('signatures').select();
      _localCache = response.map((json) => Signature.fromJson(json)).toList();

      await _saveToLocalStorage();

      return (_localCache.length, 'Mise à jour réussie');
    } catch (e) {
      return (_localCache.length, 'Utilisation des signatures locales');
    }
  }

  static List<Signature> getLocalSignatures() => _localCache;
  static void clearCache() => _localCache.clear();
}