import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';

class SignatureGenerator {
  static Future<Map<String, dynamic>> analyzeStructure(String folderPath) async {
    final dir = Directory(folderPath);
    if (!await dir.exists()) return {};
    Map<String, dynamic> structure = {};
    await for (final entity in dir.list()) {
      final name = entity.path.split(Platform.pathSeparator).last;
      if (entity is Directory) {
        structure[name] = await analyzeStructure(entity.path);
      } else {
        structure[name] = 'file';
      }
    }
    return structure;
  }

  static String generateHash(Map<String, dynamic> structure) {
    final jsonStr = jsonEncode(structure);
    return sha256.convert(utf8.encode(jsonStr)).toString();
  }

  static Future<Map<String, dynamic>> generateSignature(String folderPath) async {
    final structure = await analyzeStructure(folderPath);
    return {'structure': structure, 'hash': generateHash(structure)};
  }
}
