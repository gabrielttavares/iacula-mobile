import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'app/app.dart';
import 'core/bootstrap/app_bootstrap.dart';
import 'core/config/crash_reporting_config.dart';

Future<void> main() async {
  await SentryFlutter.init(
    (options) {
      options.dsn = sentryDsn;
      options.environment = kReleaseMode ? 'production' : 'debug';
      options.sendDefaultPii = false;
    },
    appRunner: startIaculaApp,
  );
}

Future<void> startIaculaApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  final overrides = await AppBootstrap.createProductionOverrides();

  runApp(ProviderScope(overrides: overrides, child: const IaculaApp()));
}
