import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/scan_viewmodel.dart';

class ScanResultPage extends StatelessWidget {
  const ScanResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ScanViewModel>();
    final results = vm.results;

    final vulnerable = results.where((r) => r.isVulnerable).toList();
    final safe = results.where((r) => !r.isVulnerable).toList();

    final List<Widget> cards = [
      Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Summary',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),
              _SummaryRow(
                label: 'Total analyzed',
                value: '${results.length}',
                color: Colors.blueGrey,
                icon: Icons.folder_open,
              ),
              _SummaryRow(
                label: 'Safe',
                value: '${safe.length}',
                color: Colors.green,
                icon: Icons.check_circle,
              ),
              _SummaryRow(
                label: 'Vulnerable',
                value: '${vulnerable.length}',
                color: Colors.red,
                icon: Icons.warning_amber,
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 24),
      const Text(
        'Vulnerable software detected',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      const SizedBox(height: 10),
    ];

    if (vulnerable.isEmpty) {
      cards.add(
        Card(
          color: Colors.green.shade50,
          child: const ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text('No vulnerability detected!'),
          ),
        ),
      );
    } else {
      for (final r in vulnerable) {
        cards.add(
          Card(
            color: Colors.red.shade50,
            child: ListTile(
              leading: const Icon(Icons.warning_amber, color: Colors.red),
              title: Text(
                r.matchedSignature?.softwareName ?? r.folderName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${r.folderName}\n${r.folderPath}'),
              isThreeLine: true,
            ),
          ),
        );
      }
    }

    cards.add(const SizedBox(height: 24));
    cards.add(
      const Text(
        'Safe folders',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
    cards.add(const SizedBox(height: 10));

    if (safe.isEmpty) {
      cards.add(
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline, color: Colors.grey),
            title: Text('No safe folder to display yet.'),
          ),
        ),
      );
    } else {
      for (final r in safe) {
        cards.add(
          Card(
            color: Colors.green.shade50,
            child: ListTile(
              leading: const Icon(Icons.verified_user, color: Colors.green),
              title: Text(
                r.folderName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(r.folderPath),
            ),
          ),
        );
      }
    }

    cards.add(const SizedBox(height: 24));
    cards.add(
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Back to home'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Scan results')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: cards,
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(label)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}