import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

/// Продвинутый сервис уведомлений
class NotificationServiceAdvanced {
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// Инициализация
  Future<void> initialize() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    _initialized = true;
  }

  /// Показать простое уведомление
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
    NotificationPriority priority = NotificationPriority.defaultPriority,
    NotificationImportance importance = NotificationImportance.defaultImportance,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'bugbounty_channel',
      'Bug Bounty Notifications',
      channelDescription: 'Notifications for bug bounty activities',
      importance: importance,
      priority: priority,
      showWhen: true,
    );

    const iosDetails = DarwinNotificationDetails();

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(id, title, body, details, payload: payload);
  }

  /// Показать уведомление с большим текстом
  Future<void> showBigTextNotification({
    required int id,
    required String title,
    required String body,
    String? summaryText,
    String? payload,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'bugbounty_channel',
      'Bug Bounty Notifications',
      channelDescription: 'Notifications for bug bounty activities',
      importance: NotificationImportance.high,
      priority: NotificationPriority.high,
      styleInformation: BigTextStyleInformation(
        body,
        summaryText: summaryText,
      ),
    );

    const iosDetails = DarwinNotificationDetails();

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(id, title, body, details, payload: payload);
  }

  /// Показать уведомление с изображением
  Future<void> showBigPictureNotification({
    required int id,
    required String title,
    required String body,
    required String imagePath,
    String? summaryText,
    String? payload,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'bugbounty_channel',
      'Bug Bounty Notifications',
      channelDescription: 'Notifications for bug bounty activities',
      importance: NotificationImportance.high,
      priority: NotificationPriority.high,
      styleInformation: BigPictureStyleInformation(
        FilePathAndroidBitmap(imagePath),
        summaryText: summaryText,
      ),
    );

    const iosDetails = DarwinNotificationDetails();

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(id, title, body, details, payload: payload);
  }

  /// Показать запланированное уведомление
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'bugbounty_channel',
      'Bug Bounty Notifications',
      channelDescription: 'Notifications for bug bounty activities',
      importance: NotificationImportance.high,
      priority: NotificationPriority.high,
    );

    const iosDetails = DarwinNotificationDetails();

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      details,
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  /// Показать периодическое уведомление
  Future<void> showPeriodicNotification({
    required int id,
    required String title,
    required String body,
    required RepeatInterval repeatInterval,
    String? payload,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'bugbounty_channel',
      'Bug Bounty Notifications',
      channelDescription: 'Notifications for bug bounty activities',
      importance: NotificationImportance.defaultImportance,
      priority: NotificationPriority.defaultPriority,
    );

    const iosDetails = DarwinNotificationDetails();

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.periodicallyShow(
      id,
      title,
      body,
      repeatInterval,
      details,
      payload: payload,
    );
  }

  /// Отменить уведомление
  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  /// Отменить все уведомления
  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  /// Получить список активных уведомлений
  Future<List<ActiveNotification>> getActiveNotifications() async {
    return await _notifications.getActiveNotifications();
  }

  /// Обработчик нажатия на уведомление
  void _onNotificationTapped(NotificationResponse response) {
    // Обработка нажатия на уведомление
    // Можно использовать payload для навигации
  }
}

