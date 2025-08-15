import 'package:aixsense/data/demo_data.dart';
import 'package:aixsense/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(dataStatusProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alerts (Simulated)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: status == DataStatus.alert ? _buildAlertCard(context) : _buildEmptyState(context),
      ),
    );
  }

  Widget _buildAlertCard(BuildContext context) {
    return Card(
      color: AixSenseTheme.alertCoral.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AixSenseTheme.alertCoral, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: AixSenseTheme.alertCoral, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Pattern Detected (Simulated)', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Creatinine rise ≥3 mg/L in 48 h in demo dataset.', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AixSenseTheme.text.withOpacity(0.8))),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () => _showLearnMoreModal(context), child: const Text('Learn More')),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () => GoRouter.of(context).go('/history'),
                  style: FilledButton.styleFrom(backgroundColor: AixSenseTheme.alertCoral, foregroundColor: AixSenseTheme.text),
                  child: const Text('Review Demo Data'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.center,
              child: Chip(
                label: const Text('Educational preview only. No clinical actions.'),
                backgroundColor: AixSenseTheme.alertCoral.withOpacity(0.2),
                labelStyle: TextStyle(color: AixSenseTheme.text, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle_outline_rounded, color: Colors.greenAccent.shade400, size: 80),
          const SizedBox(height: 20),
          Text('No Alerts', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('Creatinine levels are stable in the selected demo scenario.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AixSenseTheme.secondary)),
        ],
      ),
    );
  }

  void _showLearnMoreModal(BuildContext context) {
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
              Text('About This Simulated Alert', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 16),
              const Text(
                'This alert is triggered by a pre-defined rule within the app''s simulated data generator. It demonstrates how a user interface could flag a significant change in creatinine values.\n\n'
                'The rule used here (a rise of ≥3 mg/L in 48 hours) is based on established clinical criteria for Acute Kidney Injury (AKI), but is for educational and demonstrative purposes only within this concept UI.\n\n'
                'This app is not a medical device and does not provide medical advice.',
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Got it')),
              ),
            ],
          ),
        );
      },
    );
  }
}