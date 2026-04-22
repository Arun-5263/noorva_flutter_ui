import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/circular_icon_button.dart';
import '../../../../core/widgets/bottom_input_bar.dart';
import '../../../chat/presentation/pages/chat_page.dart';
import '../widgets/priority_conversation_card.dart';
import '../widgets/home_character_display.dart';
import '../widgets/main_message_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Top Bar
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircularIconButton(assetPath: 'assets/icons/menu.png', onTap: () {}),
                  CircularIconButton(
                      assetPath: 'assets/icons/notification.png',
                      onTap: () {},
                      hasBadge: true),
                ],
              ),
            ),

            // Main Message Card (Hey Rakesh)
            const Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: MainMessageCard(),
            ),

            // Character
            Positioned(
              bottom: 0,
              right: 0,
              child: HomeCharacterDisplay(screenHeight: screenHeight),
            ),

            // Priority Conversation Card & Bottom Input
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: PriorityConversationCard(),
                  ),
                  BottomInputBar(showGuide: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
