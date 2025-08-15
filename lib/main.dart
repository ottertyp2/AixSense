import 'package:aixsense/router.dart';
import 'package:aixsense/services/notification_service.dart';
import 'package:aixsense/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// KORREKTUR: main wird async, um auf die Initialisierung warten zu können
Future<void> main() async {
  // Stellt sicher, dass die Flutter-Bindungen initialisiert sind
  WidgetsFlutterBinding.ensureInitialized();
  // Initialisiert den Notification-Service
  await NotificationService().init();
  
  runApp(
    const ProviderScope(
      child: AixSenseApp(),
    ),
  );
}

class AixSenseApp extends ConsumerWidget {
  const AixSenseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'AixSense',
      theme: AixSenseTheme.darkTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}