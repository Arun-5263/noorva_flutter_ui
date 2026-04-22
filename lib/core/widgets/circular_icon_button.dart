import 'package:flutter/material.dart';
import '../theme/colors.dart';

class CircularIconButton extends StatelessWidget {
  final IconData? icon;
  final String? assetPath;
  final VoidCallback onTap;
  final bool hasBadge;

  const CircularIconButton({
    Key? key,
    this.icon,
    this.assetPath,
    required this.onTap,
    this.hasBadge = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 44,
        height: 44,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            if (assetPath != null)
              Image.asset(
                assetPath!,
                width: 30,
                height: 30,
              )
            else if (icon != null)
              Icon(icon, size: 20),
            if (hasBadge)
              Positioned(
                top: 10,
                right: 12,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
