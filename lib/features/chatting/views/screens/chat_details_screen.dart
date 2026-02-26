import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/features/chatting/controller/chatting_details_controller.dart';
import 'package:seer_app_driver_side/features/chatting/model/chat_model.dart';
import 'package:seer_app_driver_side/features/chatting/views/widgets/chat_bubble.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class ChatDetailsScreen extends StatelessWidget {
  final ChatModel chatData;
  const ChatDetailsScreen({super.key, required this.chatData});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(ChattingDetailsController(chatData: chatData));

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      resizeToAvoidBottomInset: true,
      appBar: SimpleAppbar(
        title: chatData.name ?? 'Chat',
        leadingIcon: SvgPicture.asset(AppSvg.backbutton),
        profileIcon: CircleAvatar(
          radius: sizer.w(21),
          backgroundImage:
              chatData.imageUrl != null &&
                      (chatData.imageUrl!.startsWith('http') ||
                          chatData.imageUrl!.startsWith('https'))
                  ? NetworkImage(chatData.imageUrl!)
                  : null,
          child:
              chatData.imageUrl == null ||
                      (!chatData.imageUrl!.startsWith('http') &&
                          !chatData.imageUrl!.startsWith('https'))
                  ? const Icon(Icons.person)
                  : null,
        ),
      ),
      body: Stack(
        children: [
          Obx(() {
            if (controller.isLoading.value && controller.messages.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.errorMessage.isNotEmpty &&
                controller.messages.isEmpty) {
              return Center(child: Text(controller.errorMessage.value));
            }

            return ListView.builder(
              controller: controller.scrollController,
              padding: EdgeInsets.only(
                top: sizer.h(10),
                bottom: sizer.h(120),
                left: sizer.w(10),
                right: sizer.w(10),
              ),
              itemCount: controller.messages.length,
              itemBuilder: (context, index) {
                final message = controller.messages[index];
                return ChatBubble(
                  message: message.message ?? '',
                  isSender: message.isSender,
                  senderName: message.isSender ? null : chatData.name,
                  profileImage: message.isSender ? null : chatData.imageUrl,
                  time: "", // You might want to format message.timestamp here
                );
              },
            );
          }),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(sizer.w(13)),
                  topRight: Radius.circular(sizer.w(13)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.sheltenGrey,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(17),
                vertical: sizer.h(14),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: sizer.w(17)),
                        decoration: BoxDecoration(
                          color: AppColor.textfieldColor.withAlpha(
                            (.1 * 255).round(),
                          ),
                          borderRadius: BorderRadius.circular(sizer.w(13)),
                          border: Border.all(
                            width: sizer.w(1),
                            color: AppColor.textBlackColor,
                          ),
                        ),
                        child: TextField(
                          controller: controller.textController,
                          style: TextStyle(
                            fontSize: sizer.w(15),
                            color: AppColor.textBlackColor,
                          ),
                          decoration: InputDecoration(
                            hintText: L10n.tr.writeYourMessageHere,
                            border: InputBorder.none,
                            hintStyle: TextStyle(
                              color: AppColor.textGreyColor,
                              fontSize: sizer.w(15),
                            ),
                          ),
                          cursorColor: AppColor.greenText,
                        ),
                      ),
                    ),
                    SizedBox(width: sizer.w(13)),
                    GestureDetector(
                      onTap: () {
                        controller.sendMessage();
                      },
                      child: CircleAvatar(
                        backgroundColor: AppColor.greenText,
                        radius: sizer.w(26),
                        child: const Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
