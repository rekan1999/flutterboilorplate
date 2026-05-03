import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/providers/app_config_provider.dart';
import 'app/providers/shared_preferences_provider.dart';
import 'core/config/app_config_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final appConfig = await const AppConfigService().load();
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        appConfigProvider.overrideWith((ref) => appConfig),
        sharedPreferencesProvider.overrideWith((ref) => sharedPreferences),
      ],
      child: const BoilerplateApp(),
    ),
  );
}
