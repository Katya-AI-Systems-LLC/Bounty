import 'package:flutter/material.dart';

/// Локализация приложения
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // Common
  String get appName => _getText('app_name', 'Bug Bounty Hunter');
  String get ok => _getText('ok', 'OK');
  String get cancel => _getText('cancel', 'Cancel');
  String get save => _getText('save', 'Save');
  String get delete => _getText('delete', 'Delete');
  String get edit => _getText('edit', 'Edit');
  String get search => _getText('search', 'Search');
  String get filter => _getText('filter', 'Filter');
  String get close => _getText('close', 'Close');
  String get back => _getText('back', 'Back');
  String get next => _getText('next', 'Next');
  String get previous => _getText('previous', 'Previous');
  String get submit => _getText('submit', 'Submit');
  String get loading => _getText('loading', 'Loading...');
  String get error => _getText('error', 'Error');
  String get success => _getText('success', 'Success');
  String get retry => _getText('retry', 'Retry');

  // Auth
  String get login => _getText('login', 'Login');
  String get logout => _getText('logout', 'Logout');
  String get username => _getText('username', 'Username');
  String get password => _getText('password', 'Password');
  String get email => _getText('email', 'Email');
  String get forgotPassword => _getText('forgot_password', 'Forgot Password?');

  // Dashboard
  String get dashboard => _getText('dashboard', 'Dashboard');
  String get totalReports => _getText('total_reports', 'Total Reports');
  String get activePrograms => _getText('active_programs', 'Active Programs');
  String get totalBounty => _getText('total_bounty', 'Total Bounty');
  String get thisMonth => _getText('this_month', 'This Month');
  String get recentReports => _getText('recent_reports', 'Recent Reports');
  String get viewAll => _getText('view_all', 'View All');

  // Reports
  String get reports => _getText('reports', 'Reports');
  String get createReport => _getText('create_report', 'Create Report');
  String get reportTitle => _getText('report_title', 'Report Title');
  String get reportDescription => _getText('report_description', 'Description');
  String get stepsToReproduce => _getText('steps_to_reproduce', 'Steps to Reproduce');
  String get proofOfConcept => _getText('proof_of_concept', 'Proof of Concept');
  String get impact => _getText('impact', 'Impact');
  String get recommendations => _getText('recommendations', 'Recommendations');
  String get severity => _getText('severity', 'Severity');
  String get status => _getText('status', 'Status');
  String get bounty => _getText('bounty', 'Bounty');

  // Programs
  String get programs => _getText('programs', 'Programs');
  String get programDetails => _getText('program_details', 'Program Details');
  String get inScope => _getText('in_scope', 'In Scope');
  String get outOfScope => _getText('out_of_scope', 'Out of Scope');
  String get rules => _getText('rules', 'Rules & Guidelines');

  // OSINT
  String get osint => _getText('osint', 'OSINT');
  String get osintTools => _getText('osint_tools', 'OSINT Tools');
  String get domain => _getText('domain', 'Domain');
  String get ipAddress => _getText('ip_address', 'IP Address');
  String get phone => _getText('phone', 'Phone');

  // Profile
  String get profile => _getText('profile', 'Profile');
  String get settings => _getText('settings', 'Settings');
  String get editProfile => _getText('edit_profile', 'Edit Profile');

  // Settings
  String get theme => _getText('theme', 'Theme');
  String get darkMode => _getText('dark_mode', 'Dark Mode');
  String get lightMode => _getText('light_mode', 'Light Mode');
  String get systemMode => _getText('system_mode', 'System');
  String get apiKeys => _getText('api_keys', 'API Keys');
  String get notifications => _getText('notifications', 'Notifications');

  String _getText(String key, String defaultValue) {
    // TODO: Implement actual localization
    return defaultValue;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ru'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

