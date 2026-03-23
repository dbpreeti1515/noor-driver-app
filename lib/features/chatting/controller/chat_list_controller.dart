import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/repositories/chat_repository.dart';
import 'package:seer_app_driver_side/features/chatting/model/chat_model.dart';

class ChatListController extends GetxController {
  final ChatRepository _repository = ChatRepository();

  final RxList<ChatModel> chats = <ChatModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchChatList();
  }

  Future<void> fetchChatList() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await _repository.getChatList();

      if (response.status.name == 'success') {
        if (response.data != null) {
          final List<dynamic> data = response.data as List<dynamic>;
          chats.assignAll(
            data
                .map((e) => ChatModel.fromJson(e as Map<String, dynamic>))
                .toList(),
          );
        }
      } else {
        errorMessage.value = response.message;
      }
    } catch (e) {
      errorMessage.value = e.toString();
      log('❌ ChatListController: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
