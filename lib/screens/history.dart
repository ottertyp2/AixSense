import 'package:aixsense/data/demo_data.dart';
import 'package:aixsense/theme.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

final timeRangeProvider = StateProvider<int>((ref) => 7);

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(creatinineDataProvider);
    final selectedRange = ref.watch(timeRangeProvider);
    final filteredData = data.where((p) => p.timestamp.isAfter(DateTime.now().subtract(Duration(days: selectedRange)))).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('History & Trends'),
      ),
      body: data.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildRangeSelector(context, ref),
                const SizedBox(height: 24),
                _buildMetaRow(context),
                const SizedBox(height: 8),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 24, 16),
                    child: _buildLineChart(context, filteredData, ref),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildRangeSelector(BuildContext context, WidgetRef ref) {
    final selectedRange = ref.watch(timeRangeProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildChip(context, ref, '24h', 1, selectedRange),
          const SizedBox(width: 12),
          _buildChip(context, ref, '7d', 7, selectedRange),
          const SizedBox(width: 12),
          _buildChip(context, ref, '30d', 30, selectedRange),
        ],
      ),
    );
  }

  Widget _buildChip(BuildContext context, WidgetRef ref, String label, int value, int selectedValue) {
    final isSelected = value == selectedValue;
    return ActionChip(
      label: Text(label),
      onPressed: () => ref.read(timeRangeProvider.notifier).state = value,
      backgroundColor: isSelected ? AixSenseTheme.accent : AixSenseTheme.cardBackground,
      labelStyle: TextStyle(color: isSelected ? AixSenseTheme.background : AixSenseTheme.text, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      side: BorderSide.none,
    );
  }

  Widget _buildMetaRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(color: AixSenseTheme.cardBackground, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Expanded(
              child: Text('Wear day 9/14 (Simulated)', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text('Next calibration in 5 days (Simulated)', textAlign: TextAlign.end, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AixSenseTheme.secondary), overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChart(BuildContext context, List<CreatinineDataPoint> data, WidgetRef ref) {
    if (data.isEmpty) return const SizedBox.shrink();
    final spots = data.map((point) => FlSpot(point.timestamp.millisecondsSinceEpoch.toDouble(), point.value)).toList();
    return LineChart(
      LineChartData(
        lineBarsData: [
          LineChartBarData(spots: spots, isCurved: true, color: AixSenseTheme.accent, barWidth: 3, dotData: const FlDotData(show: false)),
        ],
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40, getTitlesWidget: (value, meta) => Text(value.toStringAsFixed(0), style: TextStyle(color: AixSenseTheme.secondary, fontSize: 12)))),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              interval: Duration(days: ref.read(timeRangeProvider)).inMilliseconds / 4,
              getTitlesWidget: (value, meta) {
                final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
                return Padding(padding: const EdgeInsets.only(top: 8.0), child: Text(DateFormat.E().add_d().format(date), style: TextStyle(color: AixSenseTheme.secondary, fontSize: 12)));
              },
            ),
          ),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(show: true, drawVerticalLine: true, getDrawingHorizontalLine: (value) => FlLine(color: AixSenseTheme.secondary.withOpacity(0.2), strokeWidth: 1), getDrawingVerticalLine: (value) => FlLine(color: AixSenseTheme.secondary.withOpacity(0.2), strokeWidth: 1)),
        borderData: FlBorderData(show: true, border: Border.all(color: AixSenseTheme.secondary.withOpacity(0.2), width: 1)),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            tooltipBgColor: AixSenseTheme.cardBackground,
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                final date = DateTime.fromMillisecondsSinceEpoch(spot.x.toInt());
                final dateString = DateFormat('MMM d, h:mm a').format(date);
                return LineTooltipItem(
                  '${spot.y.toStringAsFixed(1)} mg/L\n',
                  TextStyle(color: AixSenseTheme.text, fontWeight: FontWeight.bold),
                  children: [TextSpan(text: dateString, style: TextStyle(color: AixSenseTheme.secondary, fontWeight: FontWeight.normal))],
                );
              }).toList();
            },
          ),
        ),
      ),
    );
  }
}
