import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/chatting/controller/chat_list_controller.dart';
import 'package:seer_app_driver_side/features/chatting/views/widgets/chat_tile.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(ChatListController());

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(title: L10n.tr.chat),
      body: Obx(() {
        if (controller.isLoading.value && controller.chats.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty && controller.chats.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(controller.errorMessage.value),
                SizedBox(height: sizer.h(10)),
                ElevatedButton(
                  onPressed: () => controller.fetchChatList(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (controller.chats.isEmpty) {
          return Center(
            child: RefreshIndicator(
              onRefresh: () => controller.fetchChatList(),
              child: Stack(
                children: [
                  ListView(),
                  const Center(child: Text('No chats yet')),
                ],
              ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => controller.fetchChatList(),
          child: ListView.builder(
            padding: EdgeInsets.all(sizer.w(4)),
            itemCount: controller.chats.length,
            itemBuilder: (context, index) {
              final chat = controller.chats[index];
              return ChatTile(
                onTap: () {
                  context.pushNamed(RouteConstants.chatDetail, extra: chat.id);
                },
                name: chat.name ?? '',
                message: chat.lastMessage ?? '',
                time: chat.time ?? '',
                imageUrl: chat.imageUrl ?? '',
              );
            },
          ),
        );
      }),
    );
  }
}
