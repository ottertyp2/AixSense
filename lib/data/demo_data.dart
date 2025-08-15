import 'dart:math';
import 'package:aixsense/services/notification_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'demo_data.g.dart';

enum DataScenario { stable, gradual, aki }
enum DataStatus { stable, rising, alert }

class CreatinineDataPoint {
  final DateTime timestamp;
  final double value;
  CreatinineDataPoint({required this.timestamp, required this.value});
}

@Riverpod(keepAlive: true)
class ScenarioNotifier extends _$ScenarioNotifier {
  @override
  DataScenario build() {
    _loadFromPrefs();
    return DataScenario.stable;
  }
  
  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final scenarioName = prefs.getString('scenario') ?? DataScenario.stable.name;
    state = DataScenario.values.firstWhere((e) => e.name == scenarioName, orElse: () => DataScenario.stable);
  }

  Future<void> setScenario(DataScenario newScenario) async {
    if (state != newScenario) {
      state = newScenario;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('scenario', newScenario.name);
      ref.read(creatinineDataProvider.notifier).regenerateData();
    }
  }

  Future<void> setRandomScenario() async {
    final current = state;
    final options = DataScenario.values.where((s) => s != current).toList();
    final next = options[Random().nextInt(options.length)];
    await setScenario(next);
  }
}

@Riverpod(keepAlive: true)
class CreatinineData extends _$CreatinineData {
  @override
  List<CreatinineDataPoint> build() {
    final scenario = ref.watch(scenarioNotifierProvider);
    return _DataGenerator(scenario).generateData();
  }

  void regenerateData() {
    final scenario = ref.read(scenarioNotifierProvider);
    state = _DataGenerator(scenario).generateData();
  }
}

@riverpod
DataStatus dataStatus(DataStatusRef ref) {
  // KORREKTUR: Listener hinzugefügt, um auf Änderungen zu reagieren
  ref.listen(creatinineDataProvider, (previous, next) {
    // Verhindert, dass eine Benachrichtigung beim App-Start gesendet wird
    if (previous == null) return;

    final status = _calculateStatus(next, ref.read(scenarioNotifierProvider));
    final prevStatus = _calculateStatus(previous, ref.read(scenarioNotifierProvider));

    // Sendet eine Benachrichtigung nur, wenn sich der Status ändert
    if (status != prevStatus) {
      if (status == DataStatus.rising) {
        NotificationService().showRisingNotification();
      } else if (status == DataStatus.alert) {
        NotificationService().showAlertNotification();
      }
    }
  });
  
  final data = ref.watch(creatinineDataProvider);
  final scenario = ref.watch(scenarioNotifierProvider);
  return _calculateStatus(data, scenario);
}

// KORREKTUR: Logik in eine separate Funktion ausgelagert
DataStatus _calculateStatus(List<CreatinineDataPoint> data, DataScenario scenario) {
  if (data.length < 2) return DataStatus.stable;

  final now = DateTime.now();
  final fortyEightHoursAgo = now.subtract(const Duration(hours: 48));
  final recentData = data.where((p) => p.timestamp.isAfter(fortyEightHoursAgo)).toList();
  if (recentData.isEmpty) return DataStatus.stable;

  double minVal = recentData.first.value;
  double maxVal = recentData.first.value;
  for (var point in recentData) {
    if (point.value < minVal) minVal = point.value;
    if (point.value > maxVal) maxVal = point.value;
  }
  
  final delta = maxVal - minVal;

  switch (scenario) {
    case DataScenario.aki:
      return (delta >= 3.0) ? DataStatus.alert : DataStatus.stable;
    case DataScenario.gradual:
      return (delta >= 1.5) ? DataStatus.rising : DataStatus.stable;
    case DataScenario.stable:
      return DataStatus.stable;
  }
}

class _DataGenerator {
  final DataScenario scenario;
  final Random _random = Random();
  _DataGenerator(this.scenario);

  List<CreatinineDataPoint> generateData() {
    final List<CreatinineDataPoint> data = [];
    final now = DateTime.now();
    final totalMinutes = 30 * 24 * 60; 
    final interval = 15;
    int numPoints = totalMinutes ~/ interval;
    double currentValue = 10.5 + (_random.nextDouble() * 1.0 - 0.5);
    const double mean = 11.0;
    const double stdDev = 0.5;

    for (int i = 0; i < numPoints; i++) {
      final timestamp = now.subtract(Duration(minutes: (numPoints - i - 1) * interval));
      double noise = (_random.nextDouble() - 0.5) * stdDev;
      double drift = (mean - currentValue) * 0.01;
      currentValue += noise + drift;
      data.add(CreatinineDataPoint(timestamp: timestamp, value: max(5.0, double.parse(currentValue.toStringAsFixed(1)))));
    }

    if (scenario == DataScenario.gradual) {
      final fortyEightHoursInPoints = (48 * 60) ~/ interval;
      if (data.length > fortyEightHoursInPoints) {
        for (int i = data.length - fortyEightHoursInPoints; i < data.length; i++) {
          data[i] = CreatinineDataPoint(
            timestamp: data[i].timestamp,
            value: data[i].value + (0.018 * (i - (data.length - fortyEightHoursInPoints))),
          );
        }
      }
    }

    if (scenario == DataScenario.aki && data.isNotEmpty) {
      final fortyEightHoursInPoints = (48 * 60) ~/ interval;
      if (data.length > fortyEightHoursInPoints) {
        final baselinePoint = data[data.length - fortyEightHoursInPoints];
        data[data.length - 1] = CreatinineDataPoint(
          timestamp: data.last.timestamp,
          value: double.parse((baselinePoint.value + 3.5 + (_random.nextDouble() * 1.0)).toStringAsFixed(1)),
        );
      }
    }
    return data;
  }
}