// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'demo_data.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dataStatusHash() => r'f5b219e7f2f8d720ed29c8d3899a85ee27f3302f';

/// See also [dataStatus].
@ProviderFor(dataStatus)
final dataStatusProvider = AutoDisposeProvider<DataStatus>.internal(
  dataStatus,
  name: r'dataStatusProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$dataStatusHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DataStatusRef = AutoDisposeProviderRef<DataStatus>;
String _$scenarioNotifierHash() => r'85eb8bc4a2808a0e64999c9973767e89c9c90d06';

/// See also [ScenarioNotifier].
@ProviderFor(ScenarioNotifier)
final scenarioNotifierProvider =
    NotifierProvider<ScenarioNotifier, DataScenario>.internal(
  ScenarioNotifier.new,
  name: r'scenarioNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$scenarioNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ScenarioNotifier = Notifier<DataScenario>;
String _$creatinineDataHash() => r'09d419c663e20eb33ec6906bad91503dd271d899';

/// See also [CreatinineData].
@ProviderFor(CreatinineData)
final creatinineDataProvider =
    NotifierProvider<CreatinineData, List<CreatinineDataPoint>>.internal(
  CreatinineData.new,
  name: r'creatinineDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$creatinineDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CreatinineData = Notifier<List<CreatinineDataPoint>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
