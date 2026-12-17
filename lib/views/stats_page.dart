import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/scan_viewmodel.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ScanViewModel>();

    final Map<String, int> hits = {};
    for (final e in vm.history) {
      if (e.vulnerable && e.matchedSoftware != null) {
        hits[e.matchedSoftware!] = (hits[e.matchedSoftware!] ?? 0) + 1;
      }
    }

    final List<Widget> cards = [
      Row(
        children: [
          _StatCard(
            title: 'Scans',
            value: '${vm.totalScans}',
            icon: Icons.search,
            color: Colors.blue,
          ),
          const SizedBox(width: 14),
          _StatCard(
            title: 'Vulnerable',
            value: '${vm.vulnerableCount}',
            icon: Icons.gpp_bad,
            color: Colors.red,
          ),
        ],
      ),
      const SizedBox(height: 14),
      Row(
        children: [
          _StatCard(
            title: 'Safe',
            value: '${vm.safeCount}',
            icon: Icons.verified_user,
            color: Colors.green,
          ),
          const SizedBox(width: 14),
          _StatCard(
            title: 'Last scan',
            value: vm.lastScanLabel,
            icon: Icons.schedule,
            color: Colors.grey,
            small: true,
          ),
        ],
      ),
      const SizedBox(height: 26),
      const Text(
        'Vulnerable software detected',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      const SizedBox(height: 10),
    ];

    if (hits.isEmpty) {
      cards.add(
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline, color: Colors.grey),
            title: Text('No vulnerable software detected yet'),
          ),
        ),
      );
    } else {
      for (final entry in hits.entries) {
        cards.add(
          Card(
            child: ListTile(
              leading: const Icon(Icons.bug_report, color: Colors.red),
              title: Text(entry.key),
              trailing: Chip(label: Text('${entry.value} times')),
            ),
          ),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: cards,
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final bool small;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 10),
              Text(
                value,
                style: TextStyle(
                  fontSize: small ? 15 : 26,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}