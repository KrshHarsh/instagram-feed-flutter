// lib/widgets/pinch_zoom_overlay.dart

import 'package:flutter/material.dart';

class PinchZoomOverlay extends StatefulWidget {
  final Widget child;
  const PinchZoomOverlay({super.key, required this.child});

  @override
  State<PinchZoomOverlay> createState() => _PinchZoomOverlayState();
}

class _PinchZoomOverlayState extends State<PinchZoomOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;
  late Animation<Offset> _offsetAnim;

  OverlayEntry? _entry;
  final _key = GlobalKey();
  double _scale = 1.0;
  Offset _offset = Offset.zero;
  Offset _startFocal = Offset.zero;
  bool _active = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
  }

  @override
  void dispose() {
    _removeEntry();
    _ctrl.dispose();
    super.dispose();
  }

  void _removeEntry() {
    _entry?.remove();
    _entry = null;
  }

  Offset get _widgetOffset {
    final rb = _key.currentContext?.findRenderObject() as RenderBox?;
    return rb?.localToGlobal(Offset.zero) ?? Offset.zero;
  }

  Size get _widgetSize {
    final rb = _key.currentContext?.findRenderObject() as RenderBox?;
    return rb?.size ?? Size.zero;
  }

  void _insertEntry() {
    _removeEntry();
    final off = _widgetOffset;
    final sz = _widgetSize;
    _entry = OverlayEntry(builder: (_) => _Overlay(
      scale: _scale,
      offset: _offset,
      widgetOffset: off,
      widgetSize: sz,
      child: widget.child,
    ));
    Overlay.of(context).insert(_entry!);
  }

  void _onScaleStart(ScaleStartDetails d) {
    if (d.pointerCount < 2) return;
    _active = true;
    _startFocal = d.focalPoint;
    _insertEntry();
  }

  void _onScaleUpdate(ScaleUpdateDetails d) {
    if (!_active) return;
    _scale = d.scale.clamp(1.0, 4.0);
    _offset = d.focalPoint - _startFocal;
    _entry?.markNeedsBuild();
  }

  void _onScaleEnd(ScaleEndDetails _) {
    if (!_active) return;
    _active = false;
    _scaleAnim = Tween(begin: _scale, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _offsetAnim = Tween(begin: _offset, end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.addListener(() {
      _scale = _scaleAnim.value;
      _offset = _offsetAnim.value;
      _entry?.markNeedsBuild();
    });
    _ctrl.forward(from: 0).then((_) {
      _scale = 1.0;
      _offset = Offset.zero;
      _removeEntry();
    });
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
        onScaleStart: _onScaleStart,
        onScaleUpdate: _onScaleUpdate,
        onScaleEnd: _onScaleEnd,
        child: Container(key: _key, child: widget.child),
      );
}

class _Overlay extends StatelessWidget {
  final double scale;
  final Offset offset;
  final Offset widgetOffset;
  final Size widgetSize;
  final Widget child;

  const _Overlay({
    required this.scale,
    required this.offset,
    required this.widgetOffset,
    required this.widgetSize,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Stack(children: [
        Positioned.fill(
          child: IgnorePointer(
            child: Container(
              color: Colors.black.withOpacity(((scale - 1.0) / 3.0).clamp(0.0, 0.75)),
            ),
          ),
        ),
        Positioned(
          left: widgetOffset.dx + offset.dx,
          top: widgetOffset.dy + offset.dy,
          width: widgetSize.width,
          height: widgetSize.height,
          child: Transform.scale(scale: scale, child: child),
        ),
      ]);
}
