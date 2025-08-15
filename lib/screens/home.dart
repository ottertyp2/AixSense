import 'package:aixsense/data/demo_data.dart';
import 'package:aixsense/theme.dart';
import 'package:aixsense/widgets/sparkline.dart';
import 'package:aixsense/widgets/status_pill.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(creatinineDataProvider);
    final status = ref.watch(dataStatusProvider);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: SvgPicture.asset(
          'assets/images/logo.svg',
          height: 36,
          colorFilter: ColorFilter.mode(AixSenseTheme.text, BlendMode.srcIn),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(color: AixSenseTheme.secondary),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(Icons.bluetooth_disabled, color: AixSenseTheme.secondary, size: 16),
                  const SizedBox(width: 6),
                  Text('Demo Mode', style: textTheme.bodySmall?.copyWith(color: AixSenseTheme.secondary, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildPrimaryStatCard(context, data, status),
          const SizedBox(height: 24),
          _buildQuickActions(context, ref),
        ],
      ),
    );
  }

  Widget _buildPrimaryStatCard(BuildContext context, List<CreatinineDataPoint> data, DataStatus status) {
    if (data.isEmpty) {
      return const Card(child: Padding(padding: EdgeInsets.all(16.0), child: Center(child: CircularProgressIndicator())));
    }
    final latestValue = data.last.value;
    final value24hAgo = data.firstWhere((p) => p.timestamp.isAfter(DateTime.now().subtract(const Duration(hours: 24))), orElse: () => data.first).value;
    final delta = latestValue - value24hAgo;

    final String statusText;
    final Color statusColor;
    final Color statusTextColor;

    switch (status) {
      case DataStatus.stable:
        statusText = 'Stable';
        statusColor = AixSenseTheme.accent;
        statusTextColor = AixSenseTheme.background;
        break;
      case DataStatus.rising:
        statusText = 'Rising';
        statusColor = Colors.orangeAccent;
        statusTextColor = AixSenseTheme.text;
        break;
      case DataStatus.alert:
        statusText = 'Pattern';
        statusColor = AixSenseTheme.alertCoral;
        statusTextColor = AixSenseTheme.text;
        break;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Current Creatinine', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AixSenseTheme.secondary)),
                StatusPill(text: statusText, color: statusColor, textColor: statusTextColor),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(latestValue.toStringAsFixed(1), style: Theme.of(context).textTheme.displayLarge),
                const SizedBox(width: 8),
                Text('mg/L', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AixSenseTheme.secondary, fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              "${delta >= 0 ? '+' : ''}${delta.toStringAsFixed(1)} vs 24h ago",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: delta.abs() > 1 ? AixSenseTheme.alertCoral : Colors.greenAccent.shade400),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 80,
              child: SparklineChart(data: data.where((p) => p.timestamp.isAfter(DateTime.now().subtract(const Duration(hours: 24)))).toList()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Actions', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildActionCard(context, icon: Icons.timeline_rounded, text: 'View History', onTap: () => GoRouter.of(context).go('/history')),
            const SizedBox(width: 16),
            _buildActionCard(context, icon: Icons.model_training_rounded, text: 'Random Scenario', onTap: () => ref.read(scenarioNotifierProvider.notifier).setRandomScenario()),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildActionCard(context, icon: Icons.refresh_rounded, text: 'New Data', onTap: () => ref.read(creatinineDataProvider.notifier).regenerateData()),
            const SizedBox(width: 16),
            _buildActionCard(context, icon: Icons.bluetooth_searching_rounded, text: 'Connect Device', onTap: () => GoRouter.of(context).push('/connect')),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(BuildContext context, {required IconData icon, required String text, required VoidCallback onTap}) {
    return Expanded(
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Icon(icon, color: AixSenseTheme.accent, size: 32),
                const SizedBox(height: 8),
                Text(text, style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
