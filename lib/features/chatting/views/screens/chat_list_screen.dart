import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/chatting/views/widgets/chat_tile.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizer(context);
    final width = AppSizer.width;
    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.chat),
      body: Padding(
        padding: EdgeInsets.all(width * .01),
        child: ListView(
          children: [
            ChatTile(
              onTap: () {
                context.pushNamed(RouteConstants.chatDetail);
              },
              name: 'Cameron Williamson',
              message: 'Lorem ipsum dolor sit amet, consectetur adip...',
              time: '08:30 AM',
              imageUrl: 'https://randomuser.me/api/portraits/men/31.jpg',
            ),
            ChatTile(
              onTap: () {
                context.pushNamed(RouteConstants.chatDetail);
              },
              name: 'Robert Fox',
              message: 'Lorem ipsum dolor sit amet, consectetur...',
              time: '08:30 AM',
              imageUrl: 'https://randomuser.me/api/portraits/women/65.jpg',
            ),
          ],
        ),
      ),
    );
  }
}
