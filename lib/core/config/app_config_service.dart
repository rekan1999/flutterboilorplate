import 'dart:convert';

import 'package:flutter/services.dart';

import 'app_config.dart';

class AppConfigService {
  const AppConfigService();

  Future<AppConfig> load() async {
    final rawJson = await rootBundle.loadString(
      'assets/config/app_config.json',
    );
    final data = jsonDecode(rawJson) as Map<String, dynamic>;
    return AppConfig.fromJson(data);
  }
}
