import 'dart:io';

import 'package:vulnerability_scanner/models/signatures.dart';
import '../utils/signature_generator.dart';
import 'database_service.dart';

class ScanResult {
  final String folderName;
  final String folderPath;
  final bool isVulnerable;
  final Signature? matchedSignature;

  ScanResult({
    required this.folderName,
    required this.folderPath,
    required this.isVulnerable,
    this.matchedSignature,
  });
}

class ScannerService {
  static Future<List<ScanResult>> scanFolder(String targetPath) async {
    final results = <ScanResult>[];
    final signatures = DatabaseService.getLocalSignatures();
    final dir = Directory(targetPath);
    if (!await dir.exists()) return results;

    await for (final entity in dir.list()) {
      if (entity is Directory) {
        final folderName = entity.path.split(RegExp(r'[/\\]')).last;
        final sigData = await SignatureGenerator.generateSignature(entity.path);
        final folderHash = sigData['hash'] as String;

        Signature? foundSig;
        for (final sig in signatures) {
          if (sig.signatureHash == folderHash) {
            foundSig = sig;
            break;
          }
        }

        results.add(ScanResult(
          folderName: folderName,
          folderPath: entity.path,
          isVulnerable: foundSig != null,
          matchedSignature: foundSig,
        ));
      }
    }
    return results;
  }
}
