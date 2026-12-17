import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/scan_viewmodel.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ScanViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan history'),
        actions: [
          if (vm.history.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Clear history',
              onPressed: () async {
                await vm.clearHistory();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('History cleared')),
                  );
                }
              },
            ),
        ],
      ),
      body: vm.history.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 72, color: Colors.grey),
            SizedBox(height: 12),
            Text('No scans yet'),
          ],
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: vm.history.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final e = vm.history[i];
          return Card(
            color: e.vulnerable
                ? Colors.red.shade50
                : Colors.green.shade50,
            child: ListTile(
              leading: Icon(
                e.vulnerable
                    ? Icons.gpp_bad
                    : Icons.verified_user,
                color: e.vulnerable ? Colors.red : Colors.green,
              ),
              title: Text(
                e.folderName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                e.vulnerable && e.matchedSoftware != null
                    ? 'Detected: ${e.matchedSoftware}\n'
                    '${formatHistoryDate(e.scannedAt)}'
                    : 'Scanned on ${formatHistoryDate(e.scannedAt)}',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}