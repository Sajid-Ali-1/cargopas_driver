import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService extends GetxService {
  IO.Socket? socket;

  void connectSocket(String token) {
    if (socket != null && socket!.connected) {
      print('Socket already connected.');
      return;
    }

    socket = IO.io('http://45.33.118.219:4371/tracking', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
      'auth': {'token': token},
      'reconnection': true,
      'reconnectionAttempts': 5,
      'reconnectionDelay': 2000, // 2 seconds
    });

    socket!.connect();
    socket!.onReconnectAttempt((_) {
      print('🔄 Attempting to reconnect...');
    });

    socket!.onConnect((_) {
      print('✅ Connected to socket');
    });

    socket!.onConnectError((data) {
      print('⚠️ Connection Error: $data');
    });
    socket!.onError((error) {
      print('❌ Socket error: $error');
    });

    socket!.on('trackingError', (data) {
      print('🚨 Tracking error event from server: $data');
    });
    socket!.onDisconnect((reason) {
      print('❌ Disconnected from socket, reason: $reason');
    });
  }

  void subscribeToTrip(int bookingId) {
    if (_isConnected()) {
      socket!.emit('subscribeToTrip', {'booking_id': bookingId});
      print('📌 Subscribed to trip: $bookingId');
    }
  }

  void unsubscribeFromTrip(int bookingId) {
    if (_isConnected()) {
      socket!.emit('unsubscribeFromTrip', {'booking_id': bookingId});
      print('📌 Unsubscribed from trip: $bookingId');
    }
  }

  void onTripLocationUpdated(Function(dynamic data) callback) {
    socket?.on('tripLocationUpdated', callback);
  }

  void submitDriverLocation({
    required int bookingId,
    required double latitude,
    required double longitude,
    double? speed,
  }) {
    if (_isConnected()) {
      socket!.emit('submitDriverLocation', {
        'booking_id': bookingId,
        'latitude': latitude,
        'longitude': longitude,
        'speed': speed ?? 0,
      });
      print(
          '📤 Driver location emitted: lat=$latitude, lng=$longitude, speed=${speed ?? 0}');
    }
  }

  void disconnect() {
    if (socket != null && socket!.connected) {
      print('🔌 Disconnecting socket...');
      socket!.disconnect();
      socket = null;
    }
  }

  bool _isConnected() {
    return socket != null && socket!.connected;
  }
}
