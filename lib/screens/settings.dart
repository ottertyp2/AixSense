import 'package:aixsense/data/demo_data.dart';
import 'package:aixsense/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentScenario = ref.watch(scenarioNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader(context, 'Demo Mode'),
          const SizedBox(height: 8),
          _buildScenarioSelector(context, ref, currentScenario),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'Device'),
          ListTile(
            leading: const Icon(Icons.bluetooth_searching_rounded),
            title: const Text('Connect to a Device'),
            subtitle: const Text('Stubbed for demo purposes'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => GoRouter.of(context).push('/connect'),
          ),
          const Divider(height: 32),
          _buildSectionHeader(context, 'About'),
          ListTile(
            leading: const Icon(Icons.info_outline_rounded),
            title: const Text('About AixSense'),
            subtitle: const Text('Disclaimers, version, and licenses'),
            onTap: () => _showAboutDialog(context),
          ),
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: const Text('View Licenses'),
            onTap: () => showLicensePage(context: context),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AixSenseTheme.accent, fontWeight: FontWeight.bold, letterSpacing: 1.2),
      ),
    );
  }

  Widget _buildScenarioSelector(BuildContext context, WidgetRef ref, DataScenario currentScenario) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Data Scenario', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('Change the underlying simulated data to see how the app responds to different trends.', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 16),
            DropdownButtonFormField<DataScenario>(
              value: currentScenario,
              decoration: const InputDecoration(border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 12.0)),
              items: DataScenario.values.map((DataScenario scenario) {
                return DropdownMenuItem<DataScenario>(value: scenario, child: Text(_getScenarioName(scenario)));
              }).toList(),
              onChanged: (DataScenario? newValue) {
                if (newValue != null) {
                  ref.read(scenarioNotifierProvider.notifier).setScenario(newValue);
                }
              },
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Generate New Data'),
                onPressed: () => ref.read(creatinineDataProvider.notifier).regenerateData(),
                style: OutlinedButton.styleFrom(foregroundColor: AixSenseTheme.accent, side: const BorderSide(color: AixSenseTheme.accent)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getScenarioName(DataScenario scenario) {
    switch (scenario) {
      case DataScenario.stable: return 'Stable (Normal Fluctuation)';
      case DataScenario.gradual: return 'Gradual Rise';
      case DataScenario.aki: return 'AKI Pattern (Sharp Rise)';
    }
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AixSenseTheme.cardBackground,
          title: const Text('About AixSense Concept'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Version 1.0.0 (Demo)', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 16),
                Text('IMPORTANT: This application is a concept user interface and is NOT FOR CLINICAL USE. It does not connect to any real sensors and all data displayed is simulated for demonstration purposes only.'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(child: const Text('Close'), onPressed: () => Navigator.of(context).pop()),
          ],
        );
      },
    );
  }
}
