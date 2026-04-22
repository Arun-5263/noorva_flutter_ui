import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/circular_icon_button.dart';
import '../../../../core/widgets/bottom_input_bar.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({Key? key}) : super(key: key);

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  @override
  Widget build(BuildContext context) {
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
                  CircularIconButton(
                    assetPath: 'assets/icons/menu.png',
                    onTap: () => Navigator.pop(context),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.highlight.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.lightbulb_outline,
                            color: AppColors.textPrimary, size: 18),
                        SizedBox(width: 8),
                        Text(
                          "Noorva Guide",
                          style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  CircularIconButton(assetPath: 'assets/icons/edit.png', onTap: () {}),
                ],
              ),
            ),

            // Message Bubble
            Positioned(
              top: 100,
              left: 32,
              right: 32,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: BoxDecoration(
                  color: AppColors.cardColor.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border, width: 1.5),
                ),
                child: const Text(
                  "I see you are ready for\nguidance. I will walk with you\nfrom here. What should we plan\nout first?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      height: 1.4,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ),

            // Character
            // Character
            Positioned(
              bottom: 0,
              right: 0,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Image.asset(
                    'assets/images/animated_image.png',
                    height: 500,
                    fit: BoxFit.contain,
                  ),
                  Positioned(
                    top: 0, // Adjust to move vertically
                    right:
                        70, // Adjust to move horizontally (left side of head)
                    child: Image.asset('assets/icons/dotts.png', height: 60),
                  ),
                ],
              ),
            ),

            // Bottom Input
            const Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: BottomInputBar(showGuide: false),
            ),
          ],
        ),
      ),
    );
  }
}
