import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import '../utils/result.dart';
import '../cache/cache_manager.dart';

/// Продвинутый сервис уведомлений
class NotificationService {
  final FlutterLocalNotificationsPlugin _notifications;
  final CacheManager _cacheManager;
  bool _isInitialized = false;

  NotificationService({
    required FlutterLocalNotificationsPlugin notifications,
    required CacheManager cacheManager,
  })  : _notifications = notifications,
        _cacheManager = cacheManager;

  /// Инициализация сервиса
  Future<Result<void>> initialize() async {
    if (_isInitialized) {
      return success(null);
    }

    try {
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

      final initialized = await _notifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
      );

      if (initialized != null && initialized) {
        _isInitialized = true;
        return success(null);
      } else {
        return failure('Failed to initialize notifications');
      }
    } catch (e) {
      return failure('Error initializing notifications: ${e.toString()}');
    }
  }

  /// Показать простое уведомление
  Future<Result<void>> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
    NotificationDetails? details,
  }) async {
    if (!_isInitialized) {
      final initResult = await initialize();
      if (initResult.isFailure) {
        return initResult;
      }
    }

    try {
      await _notifications.show(
        id,
        title,
        body,
        details ?? _defaultNotificationDetails(),
        payload: payload,
      );
      return success(null);
    } catch (e) {
      return failure('Failed to show notification: ${e.toString()}');
    }
  }

  /// Показать уведомление с большим текстом
  Future<Result<void>> showBigTextNotification({
    required int id,
    required String title,
    required String body,
    String? summary,
    String? payload,
  }) async {
    final bigTextStyleInformation = BigTextStyleInformation(
      body,
      summaryText: summary,
    );

    final androidDetails = AndroidNotificationDetails(
      'big_text_channel',
      'Big Text Notifications',
      channelDescription: 'Notifications with big text',
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: bigTextStyleInformation,
    );

    final details = NotificationDetails(android: androidDetails);

    return showNotification(
      id: id,
      title: title,
      body: body,
      payload: payload,
      details: details,
    );
  }

  /// Показать уведомление с изображением
  Future<Result<void>> showBigPictureNotification({
    required int id,
    required String title,
    required String body,
    required String imagePath,
    String? summary,
    String? payload,
  }) async {
    final bigPictureStyleInformation = BigPictureStyleInformation(
      FilePathAndroidBitmap(imagePath),
      summaryText: summary,
    );

    final androidDetails = AndroidNotificationDetails(
      'big_picture_channel',
      'Big Picture Notifications',
      channelDescription: 'Notifications with big pictures',
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: bigPictureStyleInformation,
    );

    final details = NotificationDetails(android: androidDetails);

    return showNotification(
      id: id,
      title: title,
      body: body,
      payload: payload,
      details: details,
    );
  }

  /// Показать прогресс-уведомление
  Future<Result<void>> showProgressNotification({
    required int id,
    required String title,
    required String body,
    required int progress,
    required int maxProgress,
    String? payload,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'progress_channel',
      'Progress Notifications',
      channelDescription: 'Notifications showing progress',
      importance: Importance.low,
      priority: Priority.low,
      onlyAlertOnce: true,
      showProgress: true,
      maxProgress: maxProgress,
      progress: progress,
    );

    final details = NotificationDetails(android: androidDetails);

    return showNotification(
      id: id,
      title: title,
      body: body,
      payload: payload,
      details: details,
    );
  }

  /// Запланировать уведомление
  Future<Result<void>> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
    NotificationDetails? details,
  }) async {
    if (!_isInitialized) {
      final initResult = await initialize();
      if (initResult.isFailure) {
        return initResult;
      }
    }

    try {
      await _notifications.zonedSchedule(
        id,
        title,
        body,
        tz.TZDateTime.from(scheduledDate, tz.local),
        details ?? _defaultNotificationDetails(),
        payload: payload,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
      return success(null);
    } catch (e) {
      return failure('Failed to schedule notification: ${e.toString()}');
    }
  }

  /// Отменить уведомление
  Future<Result<void>> cancelNotification(int id) async {
    try {
      await _notifications.cancel(id);
      return success(null);
    } catch (e) {
      return failure('Failed to cancel notification: ${e.toString()}');
    }
  }

  /// Отменить все уведомления
  Future<Result<void>> cancelAllNotifications() async {
    try {
      await _notifications.cancelAll();
      return success(null);
    } catch (e) {
      return failure('Failed to cancel all notifications: ${e.toString()}');
    }
  }

  /// Получить активные уведомления
  Future<Result<List<ActiveNotification>>> getActiveNotifications() async {
    try {
      final notifications = await _notifications.getActiveNotifications();
      return success(notifications);
    } catch (e) {
      return failure('Failed to get active notifications: ${e.toString()}');
    }
  }

  /// Обработчик нажатия на уведомление
  void _onNotificationTapped(NotificationResponse response) {
    // Сохранить информацию о нажатии
    _cacheManager.set(
      'notification_tapped_${response.id}',
      {
        'id': response.id,
        'payload': response.payload,
        'action_id': response.actionId,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Дефолтные настройки уведомления
  NotificationDetails _defaultNotificationDetails() {
    const androidDetails = AndroidNotificationDetails(
      'default_channel',
      'Default Notifications',
      channelDescription: 'Default notification channel',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );

    const iosDetails = DarwinNotificationDetails();

      return const NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
  }
}

