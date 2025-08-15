import 'package:aixsense/theme.dart';
import 'package:flutter/material.dart';

class ConnectScreen extends StatelessWidget {
  const ConnectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect Device'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildInfoPanel(context),
            const SizedBox(height: 24),
            _buildDeviceList(context),
            const Spacer(),
            _buildHelpLink(context),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: null,
              icon: const Icon(Icons.bluetooth_searching),
              label: const Text('Scan for devices (Demo Only)'),
              style: FilledButton.styleFrom(minimumSize: const Size(double.infinity, 50), backgroundColor: Colors.grey.shade800, disabledBackgroundColor: Colors.grey.shade800),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoPanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AixSenseTheme.cardBackground, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(Icons.info_outline_rounded, color: AixSenseTheme.secondary, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text('This prototype UI does not pair with hardware.', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AixSenseTheme.secondary))),
        ],
      ),
    );
  }

  Widget _buildDeviceList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('AVAILABLE DEVICES', style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AixSenseTheme.accent, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        const SizedBox(height: 8),
        ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade800)),
          leading: const Icon(Icons.sensors_rounded, color: AixSenseTheme.accent),
          title: const Text('AixSense Patch-001'),
          trailing: Chip(label: const Text('Unavailable in Demo'), backgroundColor: AixSenseTheme.background, labelStyle: TextStyle(color: AixSenseTheme.secondary)),
          onTap: null,
        ),
      ],
    );
  }

  Widget _buildHelpLink(BuildContext context) {
    return TextButton(onPressed: () => _showHelpSheet(context), child: const Text('How do real devices connect?'));
  }

  void _showHelpSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AixSenseTheme.cardBackground,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Connecting a Real Device', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 16),
              const Text('In a production version of this app, you would connect to the AixSense wearable patch via Bluetooth Low Energy (BLE).\n\n1. Ensure Bluetooth is enabled on your phone.\n2. Press the "Scan for devices" button.\n3. Select your patch from the list to initiate pairing.\n\nThis functionality is disabled in this demo.'),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
              ),
            ],
          ),
        );
      },
    );
  }
}
