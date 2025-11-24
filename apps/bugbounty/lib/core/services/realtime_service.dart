import 'dart:async';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import '../../features/realtime/presentation/models/realtime_activity.dart';
import '../../features/realtime/presentation/models/realtime_stats.dart';
import '../config/app_config.dart';

class RealtimeService {
  final Logger _logger = Logger();
  WebSocketChannel? _channel;
  Timer? _reconnectTimer;
  Timer? _heartbeatTimer;
  bool _isConnecting = false;
  bool _isConnected = false;

  Function(RealtimeActivity)? onActivity;
  Function(RealtimeStats)? onStatsUpdate;
  Function(bool)? onConnectionChange;
  Function(String)? onError;

  Future<void> connect() async {
    if (_isConnecting || _isConnected) return;

    _isConnecting = true;
    try {
      final wsUrl = AppConfig.realtimeWebSocketUrl;
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

      _channel!.stream.listen(
        _handleMessage,
        onError: _handleError,
        onDone: _handleDisconnect,
        cancelOnError: false,
      );

      _isConnected = true;
      _isConnecting = false;
      onConnectionChange?.call(true);
      _startHeartbeat();
      _logger.i('Real-time service connected');
    } catch (e) {
      _isConnecting = false;
      _logger.e('Failed to connect to real-time service: $e');
      onError?.call(e.toString());
      _scheduleReconnect();
    }
  }

  Future<void> disconnect() async {
    _reconnectTimer?.cancel();
    _heartbeatTimer?.cancel();
    await _channel?.sink.close();
    _channel = null;
    _isConnected = false;
    onConnectionChange?.call(false);
    _logger.i('Real-time service disconnected');
  }

  void _handleMessage(dynamic message) {
    try {
      final data = message as Map<String, dynamic>;
      final type = data['type'] as String?;

      switch (type) {
        case 'activity':
          final activity = RealtimeActivity.fromJson(data['data'] as Map<String, dynamic>);
          onActivity?.call(activity);
          break;
        case 'stats':
          final stats = RealtimeStats.fromJson(data['data'] as Map<String, dynamic>);
          onStatsUpdate?.call(stats);
          break;
        case 'ping':
          _sendMessage({'type': 'pong'});
          break;
        default:
          _logger.w('Unknown message type: $type');
      }
    } catch (e) {
      _logger.e('Error handling message: $e');
      onError?.call('Failed to parse message: $e');
    }
  }

  void _handleError(dynamic error) {
    _logger.e('WebSocket error: $error');
    onError?.call(error.toString());
    _handleDisconnect();
  }

  void _handleDisconnect() {
    _isConnected = false;
    onConnectionChange?.call(false);
    _logger.w('WebSocket disconnected');
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 5), () {
      if (!_isConnected && !_isConnecting) {
        _logger.i('Attempting to reconnect...');
        connect();
      }
    });
  }

  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (_isConnected) {
        _sendMessage({'type': 'ping'});
      }
    });
  }

  void _sendMessage(Map<String, dynamic> message) {
    if (_isConnected && _channel != null) {
      try {
        _channel!.sink.add(message);
      } catch (e) {
        _logger.e('Failed to send message: $e');
      }
    }
  }

  Future<void> refresh() async {
    if (_isConnected) {
      _sendMessage({'type': 'refresh'});
    }
  }

  void subscribe(String channel) {
    if (_isConnected) {
      _sendMessage({
        'type': 'subscribe',
        'channel': channel,
      });
    }
  }

  void unsubscribe(String channel) {
    if (_isConnected) {
      _sendMessage({
        'type': 'unsubscribe',
        'channel': channel,
      });
    }
  }
}

final realtimeServiceProvider = Provider<RealtimeService>((ref) {
  return RealtimeService();
});

