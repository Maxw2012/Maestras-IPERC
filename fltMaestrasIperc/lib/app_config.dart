import 'dart:convert';
import 'package:flutter/services.dart';

class AppConfig {
  final String baseUrlInterno;
  final String apiKey;
  final String baseUrlTerceros;
  final String apiKeyTerceros;

  AppConfig({
    required this.baseUrlInterno,
    required this.apiKey,
    required this.baseUrlTerceros,
    required this.apiKeyTerceros,
  });

  factory AppConfig.fromJson(Map<String, dynamic> json, {bool isDev = false}) {
    return AppConfig(
      baseUrlInterno: isDev ? json['baseUrlDev'] : json['baseUrlProd'],
      apiKey: json['apiKey'],
      baseUrlTerceros: isDev ? json['baseUrlTercerosDev'] : json['baseUrlTercerosProd'],
      apiKeyTerceros: json['apiKeyTerceros'],
    );
  }
}

/// Método global para cargar config.json
Future<AppConfig> loadConfig({bool isDev = false}) async {
  final configString = await rootBundle.loadString('assets/config.json');
  final Map<String, dynamic> jsonMap = json.decode(configString);
  return AppConfig.fromJson(jsonMap, isDev: isDev);
}
