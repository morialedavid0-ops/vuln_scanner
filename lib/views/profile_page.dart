import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/scan_viewmodel.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  /// Shows the About dialog when the button is tapped.
  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.shield_outlined, color: Color(0xFFC6A9A0)),
            SizedBox(width: 8),
            Text('VulnGuard'),
          ],
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _AboutRow(label: 'Version', value: '1.0.0'),
              _AboutRow(
                label: 'Platform',
                value: 'Windows (Flutter Desktop)',
              ),
              _AboutRow(
                label: 'Architecture',
                value: 'MVVM: models, viewmodels, views, services',
              ),
              _AboutRow(
                label: 'Database',
                value: 'Supabase online + offline local copy',
              ),
              _AboutRow(
                label: 'Features',
                value:
                'Signature-based folder scanning, history, statistics',
              ),
              _AboutRow(label: 'Year', value: '2026'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ScanViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 44,
                  backgroundColor: Color(0xFFC6A9A0),
                  child: Icon(
                    Icons.shield_outlined,
                    size: 44,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'VulnGuard',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                const Text(
                  'Version 1.0.0 · Works offline',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          _StatTile(
            icon: Icons.search,
            title: 'Scans performed',
            value: '${vm.totalScans}',
            color: Colors.blue,
          ),
          _StatTile(
            icon: Icons.gpp_bad,
            title: 'Vulnerable software',
            value: '${vm.vulnerableCount}',
            color: Colors.red,
          ),
          _StatTile(
            icon: Icons.verified_user,
            title: 'Safe folders',
            value: '${vm.safeCount}',
            color: Colors.green,
          ),
          const SizedBox(height: 20),
          // About button: opens a details dialog on tap.
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 16,
              ),
              alignment: Alignment.centerLeft,
            ),
            onPressed: () => _showAbout(context),
            icon: const Icon(Icons.info_outline),
            label: const Text('About VulnGuard'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () async {
              await vm.clearHistory();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('History cleared')),
                );
              }
            },
            icon: const Icon(Icons.delete_sweep),
            label: const Text('Clear history'),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        trailing: Text(
          value,
          style: TextStyle(
              fontWeight: FontWeight.bold, color: color, fontSize: 18),
        ),
      ),
    );
  }
}

class _AboutRow extends StatelessWidget {
  final String label;
  final String value;

  const _AboutRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}