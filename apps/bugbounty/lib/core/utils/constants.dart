class AppConstants {
  // API Endpoints
  static const String hackerOneApiBase = 'https://api.hackerone.com/v1';
  static const String bugcrowdApiBase = 'https://api.bugcrowd.com';
  static const String intigritiApiBase = 'https://api.intigriti.com';
  
  // OSINT Services
  static const String shodanApiBase = 'https://api.shodan.io';
  static const String censysApiBase = 'https://search.censys.io/api/v2';
  static const String virustotalApiBase = 'https://www.virustotal.com/vtapi/v2';
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String usernameKey = 'username';
  static const String emailKey = 'email';
  static const String darkModeKey = 'dark_mode';
  
  // Severity Levels
  static const List<String> severities = [
    'Critical',
    'High',
    'Medium',
    'Low',
    'Info',
  ];
  
  // Report Statuses
  static const List<String> reportStatuses = [
    'New',
    'Triaged',
    'Resolved',
    'Duplicate',
    'Informative',
    'Not Applicable',
  ];
  
  // Program Types
  static const List<String> programTypes = [
    'Public',
    'Private',
    'VDP',
  ];

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 10);

  // Cache
  static const Duration cacheExpiration = Duration(hours: 1);

  // Retry
  static const int defaultMaxRetries = 3;
  static const Duration defaultRetryDelay = Duration(seconds: 1);

  // Debounce
  static const Duration defaultDebounceDelay = Duration(milliseconds: 500);

  // Throttle
  static const Duration defaultThrottleDelay = Duration(milliseconds: 300);

  // Animation
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);

  // Network
  static const Duration networkCheckInterval = Duration(seconds: 5);

  // Notifications
  static const String notificationChannelId = 'bugbounty_channel';
  static const String notificationChannelName = 'Bug Bounty Notifications';
}
