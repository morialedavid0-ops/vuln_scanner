import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/scan_viewmodel.dart';

class ScanResultPage extends StatelessWidget {
  const ScanResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ScanViewModel>(context);
    final vulnerable = vm.results.where((r) => r.isVulnerable).toList();
    final safe = vm.results.where((r) => !r.isVulnerable).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('📋 Résultats du Scan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(children: [
                const Text('Résumé', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Text('Total analysé : ${vm.results.length}', style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text('✅ Sûrs : ${safe.length}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600)),
                Text('⚠️ Vulnérables : ${vulnerable.length}', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
          const SizedBox(height: 24),
          const Text('🔴 Logiciels vulnérables détectés', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          if (vulnerable.isEmpty)
            const Card(color: Color(0xFFE8F5E9), child: ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text('Aucune vulnérabilité détectée !'),
            ))
          else
            ...vulnerable.map((r) => Card(
              color: const Color(0xFFFFEBEE),
              child: ListTile(
                leading: const Icon(Icons.warning_amber, color: Colors.red, size: 32),
                title: Text(r.matchedSignature?.softwareName ?? 'Inconnu', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Chemin : ${r.folderPath}'),
                    if (r.matchedSignature?.version != null)
                      Text('Version : ${r.matchedSignature!.version}'),
                    if (r.matchedSignature?.description != null)
                      Text('Info : ${r.matchedSignature!.description}'),
                  ],
                ),
                isThreeLine: true,
              ),
            )),
          const SizedBox(height: 24),
          const Text('🟢 Logiciels sûrs', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...safe.map((r) => ListTile(
            leading: const Icon(Icons.check_circle, color: Colors.green),
            title: Text(r.folderName),
            subtitle: Text(r.folderPath, style: const TextStyle(fontSize: 12)),
          )),
        ],
      ),
    );
  }
}