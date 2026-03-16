// lib/widgets/top_nav_bar.dart

import 'package:flutter/material.dart';

class InstagramTopBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onNotification;
  final VoidCallback onMessages;

  const InstagramTopBar({
    super.key,
    required this.onNotification,
    required this.onMessages,
  });

  @override
  Size get preferredSize => const Size.fromHeight(44);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 44,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(children: [
              // Instagram wordmark
              const _Logo(),
              const Spacer(),
              // Notifications bell
              _TopBtn(icon: Icons.favorite_border, onTap: onNotification),
              const SizedBox(width: 6),
              // Messenger / DM
              _TopBtn(
                customIcon: Icon(Icons.message_outlined),
                onTap: onMessages,
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _TopBtn extends StatelessWidget {
  final IconData? icon;
  final Widget? customIcon;
  final VoidCallback onTap;

  const _TopBtn({this.icon, this.customIcon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: customIcon ?? Icon(icon!, size: 27, color: Colors.black),
        ),
      );
}

// ── Instagram wordmark using serif-ish styling ───────────────────────────────
class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Instagram',
      style: TextStyle(
          fontFamily: 'serif',
          fontSize: 23,
          fontWeight: FontWeight.w400,
          color: Colors.black,
          letterSpacing: -0.3,
          height: 1.0,
          fontStyle: FontStyle.italic),
    );
  }
}

// ── Custom Messenger / Direct icon ───────────────────────────────────────────
class _MessengerIcon extends StatelessWidget {
  const _MessengerIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 27,
      height: 27,
      child: CustomPaint(painter: _MessengerPainter()),
    );
  }
}

class _MessengerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Speech bubble body
    final path = Path();
    path.addOval(Rect.fromLTWH(1, 1, size.width - 2, size.height * 0.78));

    // Lightning bolt inside
    canvas.drawPath(path, paint);

    // Lightning bolt
    final bolt = Path();
    bolt.moveTo(size.width * 0.37, size.height * 0.52);
    bolt.lineTo(size.width * 0.5, size.height * 0.3);
    bolt.lineTo(size.width * 0.5, size.height * 0.48);
    bolt.lineTo(size.width * 0.63, size.height * 0.48);
    bolt.lineTo(size.width * 0.5, size.height * 0.68);
    bolt.lineTo(size.width * 0.5, size.height * 0.52);
    bolt.close();
    canvas.drawPath(bolt, paint..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(_) => false;
}
