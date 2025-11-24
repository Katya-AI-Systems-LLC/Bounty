import 'package:shared_preferences/shared_preferences.dart';

class AppConfig {
  static const String appName = 'Bug Bounty Hunter';
  static const String appVersion = '1.0.0';

  // API Endpoints
  static const String hackerOneApiBase = 'https://api.hackerone.com/v1';
  static const String bugcrowdApiBase = 'https://api.bugcrowd.com';
  static const String intigritiApiBase = 'https://api.intigriti.com';

  // OSINT Services
  static const String shodanApiBase = 'https://api.shodan.io';
  static const String censysApiBase = 'https://search.censys.io/api/v2';
  static const String virustotalApiBase = 'https://www.virustotal.com/vtapi/v2';

  // Real-time Services
  static const String realtimeWebSocketUrl = 'wss://api.bugbountyhunter.com/realtime';

  // AI Services
  static const String openAiApiBase = 'https://api.openai.com/v1';
  static const String anthropicApiBase = 'https://api.anthropic.com/v1';

  static SharedPreferences? _prefs;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get prefs => _prefs!;

  // API Keys storage
  static Future<void> saveApiKey(String service, String key) async {
    await _prefs?.setString('api_key_$service', key);
  }

  static String? getApiKey(String service) {
    return _prefs?.getString('api_key_$service');
  }

  // User preferences
  static Future<void> setDarkMode(bool enabled) async {
    await _prefs?.setBool('dark_mode', enabled);
  }

  static bool getDarkMode() {
    return _prefs?.getBool('dark_mode') ?? false;
  }
}

