import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';
import 'package:seer_app_driver_side/data/repositories/chat_repository.dart';
import 'package:seer_app_driver_side/features/chatting/model/chat_detail_model.dart';
import 'package:seer_app_driver_side/features/chatting/model/chat_model.dart';

class ChattingDetailsController extends GetxController {
  final ChatRepository _repository = ChatRepository();
  final ChatModel chatData;

  ChattingDetailsController({required this.chatData});

  final RxList<ChatMessage> messages = <ChatMessage>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final textController = TextEditingController();
  final scrollController = ScrollController();

  String? _currentUserId;

  @override
  void onInit() {
    super.onInit();
    _loadUserIdAndFetchMessages();
  }

  Future<void> _loadUserIdAndFetchMessages() async {
    _currentUserId = await UserPreferences().getDriverId();
    fetchMessages();
  }

  Future<void> fetchMessages() async {
    if (chatData.id == null) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await _repository.getChatDetails(chatData.id!);

      if (response.status.name == 'success') {
        if (response.data != null) {
          final List<dynamic> data = response.data as List<dynamic>;
          messages.assignAll(
            data
                .map(
                  (e) => ChatMessage.fromJson(
                    e as Map<String, dynamic>,
                    _currentUserId ?? '',
                  ),
                )
                .toList(),
          );
          _scrollToBottom();
        }
      } else {
        errorMessage.value = response.message;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      log('❌ ChattingDetailsController fetchMessages: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendMessage() async {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    // Add message locally first for responsiveness
    final newMessage = ChatMessage(
      message: text,
      isSender: true,
      timestamp: DateTime.now(),
      senderId: _currentUserId,
    );
    messages.add(newMessage);
    textController.clear();
    _scrollToBottom();

    try {
      // In a real socket implementation, we'd emit here.
      // For now, assuming an API endpoint or socket service call.
      // result = await _repository.sendMessage(chatData.id!, text);
    } catch (e) {
      log('❌ ChattingDetailsController sendMessage: $e');
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    textController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
