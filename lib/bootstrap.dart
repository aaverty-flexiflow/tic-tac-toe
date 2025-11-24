import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/di/locator.dart';

Future<void> bootstrap({
  Future<void> Function()? configure,
  List<Override> providerOverrides = const [],
}) async {
  WidgetsFlutterBinding.ensureInitialized();
  if (configure != null) {
    await configure();
  } else {
    await configureDependencies();
  }
  runApp(
    ProviderScope(
      overrides: providerOverrides,
      child: const TicTacToeApp(),
    ),
  );
}

