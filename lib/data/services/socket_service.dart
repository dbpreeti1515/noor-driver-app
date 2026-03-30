import 'dart:developer';
import 'package:seer_app_driver_side/utils/ApiConstants/api_constants.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';
import 'package:seer_app_driver_side/features/chatting/model/chat_detail_model.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  io.Socket? _socket;
  bool _isConnected = false;

  bool get isConnected => _isConnected;

  // Callback for new messages
  Function(ChatDetailModel)? onChatMessageReceived;

  Future<void> initSocket() async {
    if (_socket != null && _socket!.connected) return;

    final token = await UserPreferences().getAccessToken();
    if (token == null) {
      log("🚫 Socket connection failed: Access token is null");
      return;
    }

    log("🔌 Initializing socket connection...");

    _socket = io.io(
      ApiConstants.baseUrls.socketUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setQuery({'token': token})
          .enableAutoConnect()
          .enableReconnection()
          .setReconnectionDelay(2000)
          .build(),
    );

    _setupListeners();
  }

  void _setupListeners() {
    _socket?.onConnect((_) {
      _isConnected = true;
      log("✅ Socket connected");
    });

    _socket?.onDisconnect((_) {
      _isConnected = false;
      log("❌ Socket disconnected");
    });

    _socket?.onConnectError((err) {
      log("🚫 Socket connection error: $err");
    });

    _socket?.on('chat:message', (data) {
      log("📩 New message received: $data");
      if (onChatMessageReceived != null && data != null) {
        try {
          Map<String, dynamic>? messageData;

          if (data is Map) {
            messageData = Map<String, dynamic>.from(data);
          } else if (data is List && data.isNotEmpty && data[0] is Map) {
            messageData = Map<String, dynamic>.from(data[0]);
          }

          if (messageData != null) {
            final message = ChatDetailModel.fromJson(messageData);
            onChatMessageReceived!(message);
          } else {
            log("⚠️ Unexpected socket data format: ${data.runtimeType}");
          }
        } catch (e, stack) {
          log("❌ Error parsing chat message: $e");
          log(stack.toString());
        }
      }
    });

    // Handle generic events if needed
    _socket?.onAny((event, data) {
      log("📡 Socket Event: $event -> $data");
    });
  }

  void joinChatRoom(String tripId) {
    log("🏠 Joining chat room for trip: $tripId");
    if (_socket != null && _isConnected) {
      log("🏠 Joining chat room for trip: $tripId");
      _socket?.emit('join_chat', tripId);
    } else {
      log("⚠️ Cannot join chat room: Socket not connected");
    }
  }

  void leaveChatRoom(String tripId) {
    if (_socket != null && _isConnected) {
      log("🚪 Leaving chat room for trip: $tripId");
      _socket?.emit('leave_chat', "join_chat");
    }
  }

  void disconnect() {
    _socket?.disconnect();
    _socket = null;
    _isConnected = false;
  }

  void dispose() {
    disconnect();
  }
}
