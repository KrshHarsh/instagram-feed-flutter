// lib/widgets/post_carousel.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'pinch_zoom_overlay.dart';

class PostCarousel extends StatefulWidget {
  final List<String> imageUrls;
  const PostCarousel({super.key, required this.imageUrls});

  @override
  State<PostCarousel> createState() => _PostCarouselState();
}

class _PostCarouselState extends State<PostCarousel> {
  int _current = 0;
  final _ctrl = PageController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final single = widget.imageUrls.length == 1;
    return Stack(alignment: Alignment.bottomCenter, children: [
      AspectRatio(
        aspectRatio: 1.0,
        child: PageView.builder(
          controller: _ctrl,
          physics: const BouncingScrollPhysics(),
          itemCount: widget.imageUrls.length,
          onPageChanged: (i) => setState(() => _current = i),
          itemBuilder: (_, i) => PinchZoomOverlay(
            child: CachedNetworkImage(
              imageUrl: widget.imageUrls[i],
              fit: BoxFit.cover,
              width: double.infinity,
              placeholder: (_, __) => Container(
                color: const Color(0xFFEFEFEF),
                child: const Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFFCCCCCC)),
                  ),
                ),
              ),
              errorWidget: (_, __, ___) => Container(
                color: const Color(0xFFEFEFEF),
                child: const Center(
                  child: Icon(Icons.broken_image_outlined, color: Color(0xFFBBBBBB), size: 44),
                ),
              ),
            ),
          ),
        ),
      ),
      if (!single)
        Positioned(
          bottom: 10,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(widget.imageUrls.length, (i) {
              final active = i == _current;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 2.5),
                width: active ? 6 : 5,
                height: active ? 6 : 5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active ? const Color(0xFF3797EF) : Colors.white.withOpacity(0.75),
                ),
              );
            }),
          ),
        ),
      if (!single)
        Positioned(
          top: 10,
          right: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.58),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_current + 1}/${widget.imageUrls.length}',
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ),
    ]);
  }
}
