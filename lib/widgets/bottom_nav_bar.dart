// lib/widgets/bottom_nav_bar.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/feed_provider.dart';

class InstagramBottomNav extends ConsumerWidget {
  const InstagramBottomNav({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(navIndexProvider);
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 0, thickness: 0.4, color: Color(0xFFDBDBDB)),
          SizedBox(
            height: 46 + bottomPad,
            child: Padding(
              padding: EdgeInsets.only(bottom: bottomPad),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavBtn(
                    index: 0,
                    current: current,
                    child: Icon(
                      current == 0 ? Icons.home : Icons.home_outlined,
                      size: 27,
                      color: Colors.black,
                    ),
                    onTap: () => ref.read(navIndexProvider.notifier).state = 0,
                  ),
                  _NavBtn(
                    index: 1,
                    current: current,
                    child: Icon(
                      Icons.search,
                      size: current == 1 ? 28 : 26,
                      color: Colors.black,
                      weight: current == 1 ? 700 : 400,
                    ),
                    onTap: () => ref.read(navIndexProvider.notifier).state = 1,
                  ),
                  _NavBtn(
                    index: 2,
                    current: current,
                    child: Icon(
                      current == 2 ? Icons.add_box : Icons.add_box_outlined,
                      size: 27,
                      color: Colors.black,
                    ),
                    onTap: () => ref.read(navIndexProvider.notifier).state = 2,
                  ),
                  _NavBtn(
                    index: 3,
                    current: current,
                    child: SizedBox(
                      width: 27,
                      height: 27,
                      child: Icon(
                        current == 2 ? Icons.photo : Icons.photo_outlined,
                        size: 27,
                        color: Colors.black,
                      ),
                    ),
                    onTap: () => ref.read(navIndexProvider.notifier).state = 3,
                  ),
                  _NavBtn(
                    index: 4,
                    current: current,
                    child: _ProfileAvatar(isActive: current == 4),
                    onTap: () => ref.read(navIndexProvider.notifier).state = 4,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final int index;
  final int current;
  final Widget child;
  final VoidCallback onTap;

  const _NavBtn({
    required this.index,
    required this.current,
    required this.child,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56,
        height: 46,
        child: Center(child: child),
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  final bool isActive;
  const _ProfileAvatar({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 27,
      height: 27,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: isActive
            ? Border.all(color: Colors.black, width: 1.8)
            : Border.all(color: Colors.transparent, width: 1.8),
      ),
      child: ClipOval(
        child: Container(
          color: const Color(0xFFEFEFEF),
          child: const Icon(Icons.person, size: 18, color: Color(0xFFAAAAAA)),
        ),
      ),
    );
  }
}

// ── Custom Reels icon (clapperboard / film strip) ─────────────────────────────
class _ReelsPainter extends CustomPainter {
  final bool active;
  const _ReelsPainter({required this.active});

  @override
  void paint(Canvas canvas, Size s) {
    final stroke = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fill = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    // Outer rounded rect
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(0.5, 3, s.width - 1, s.height - 3.5),
      const Radius.circular(3.5),
    );
    canvas.drawRRect(body, stroke);

    // Top strip line
    canvas.drawLine(Offset(0.5, 8.5), Offset(s.width - 0.5, 8.5),
        stroke..strokeWidth = 1.3);

    // Film perforations (top)
    for (double x = 3.5; x < s.width - 3; x += 7) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(x, 0.5, 4.5, 3.5), const Radius.circular(0.8)),
        fill,
      );
    }

    // Play triangle
    final tri = Path()
      ..moveTo(s.width * 0.36, s.height * 0.50)
      ..lineTo(s.width * 0.36, s.height * 0.84)
      ..lineTo(s.width * 0.73, s.height * 0.67)
      ..close();
    canvas.drawPath(tri, fill);
  }

  @override
  bool shouldRepaint(_ReelsPainter old) => old.active != active;
}
