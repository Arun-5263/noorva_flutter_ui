import 'package:flutter/material.dart';
import '../../../chat/presentation/pages/chat_page.dart';

/// Displays the main character image and thought-bubble dots.
class HomeCharacterDisplay extends StatelessWidget {
  final double screenHeight;

  const HomeCharacterDisplay({
    Key? key,
    required this.screenHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChatPage()),
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Image.asset(
            'assets/images/animated_image.png',
            height: screenHeight * 0.64, 
            fit: BoxFit.contain,
          ),
          Positioned(
            right: 120,
            top: 0, 
            child: Image.asset('assets/icons/dotts.png', height: 60),
          ),
        ],
      ),
    );
  }
}
