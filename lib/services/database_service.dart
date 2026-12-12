import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vulnerability_scanner/models/signatures.dart';

class DatabaseService {
  static final SupabaseClient _client = Supabase.instance.client;
  static List<Signature> _localCache = [];

  static Future<(int, String)> updateSignatures() async {
    try {
      final response = await _client.from('signatures').select().order('software_name', ascending: true);
      _localCache = response.map((json) => Signature.fromJson(json)).toList();
      return (_localCache.length, 'Mise à jour réussie');
    } catch (e) {
      return (0, 'Erreur : $e');
    }
  }

  static List<Signature> getLocalSignatures() => _localCache;
  static void clearCache() => _localCache.clear();
}
