// lib/screens/explore_screen.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

const _exploreImages = [
  'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
  'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=400&q=80',
  'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=400&q=80',
  'https://images.unsplash.com/photo-1518173946687-a4c8892bbd9f?w=400&q=80',
  'https://images.unsplash.com/photo-1540206395-68808572332f?w=400&q=80',
  'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=400&q=80',
  'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?w=400&q=80',
  'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=400&q=80',
  'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&q=80',
  'https://images.unsplash.com/photo-1682686581498-5e85c7228119?w=400&q=80',
  'https://images.unsplash.com/photo-1682687220742-aba13b6e50ba?w=400&q=80',
  'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?w=400&q=80',
  'https://images.unsplash.com/photo-1504701954957-2010ec3bcec1?w=400&q=80',
  'https://images.unsplash.com/photo-1502082553048-f009c37129b9?w=400&q=80',
  'https://images.unsplash.com/photo-1511884642898-4c92249e20b6?w=400&q=80',
  'https://images.unsplash.com/photo-1506197603052-3cc9c3a201bd?w=400&q=80',
  'https://images.unsplash.com/photo-1682687220208-22d7a2543e88?w=400&q=80',
  'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&q=80',
];

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchCtrl = TextEditingController();
  bool _searching = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ── Search bar ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _searching = true),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFEFEF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 10),
                            const Icon(Icons.search, size: 18, color: Color(0xFF737373)),
                            const SizedBox(width: 6),
                            _searching
                                ? Expanded(
                                    child: TextField(
                                      controller: _searchCtrl,
                                      autofocus: true,
                                      style: const TextStyle(fontSize: 14),
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        hintText: 'Search',
                                        hintStyle: TextStyle(
                                          color: Color(0xFF8E8E8E),
                                          fontSize: 14,
                                        ),
                                        isDense: true,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                    ),
                                  )
                                : const Text(
                                    'Search',
                                    style: TextStyle(
                                      color: Color(0xFF8E8E8E),
                                      fontSize: 14,
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (_searching) ...[
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        _searchCtrl.clear();
                        FocusScope.of(context).unfocus();
                        setState(() => _searching = false);
                      },
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            // ── Grid ────────────────────────────────────────────────────
            Expanded(
              child: _ExploreGrid(images: _exploreImages),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExploreGrid extends StatelessWidget {
  final List<String> images;
  const _ExploreGrid({required this.images});

  // Instagram explore uses a repeating 3-cell pattern:
  // Row A: 1 big (2/3) | 2 small stacked (1/3)
  // Row B: 2 small stacked (1/3) | 1 big (2/3)
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final gap = 2.0;
    final cellSmall = (w - gap * 2) / 3;
    final cellBig = cellSmall * 2 + gap;

    final rows = <Widget>[];
    int idx = 0;

    while (idx + 2 < images.length) {
      final isEven = (idx ~/ 3) % 2 == 0;
      if (isEven) {
        // Big left, 2 small right
        rows.add(Row(
          children: [
            _Cell(url: images[idx], w: cellBig, h: cellBig, isVideo: idx % 5 == 0),
            SizedBox(width: gap),
            Column(children: [
              _Cell(url: images[idx + 1], w: cellSmall, h: cellSmall, isCarousel: (idx + 1) % 4 == 0),
              SizedBox(height: gap),
              _Cell(url: images[idx + 2], w: cellSmall, h: cellSmall, isVideo: (idx + 2) % 6 == 0),
            ]),
          ],
        ));
      } else {
        // 2 small left, big right
        rows.add(Row(
          children: [
            Column(children: [
              _Cell(url: images[idx], w: cellSmall, h: cellSmall, isCarousel: idx % 4 == 0),
              SizedBox(height: gap),
              _Cell(url: images[idx + 1], w: cellSmall, h: cellSmall, isVideo: (idx + 1) % 5 == 0),
            ]),
            SizedBox(width: gap),
            _Cell(url: images[idx + 2], w: cellBig, h: cellBig, isVideo: (idx + 2) % 7 == 0),
          ],
        ));
      }
      rows.add(SizedBox(height: gap));
      idx += 3;
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: rows,
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  final String url;
  final double w;
  final double h;
  final bool isVideo;
  final bool isCarousel;

  const _Cell({
    required this.url,
    required this.w,
    required this.h,
    this.isVideo = false,
    this.isCarousel = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(color: const Color(0xFFEEEEEE)),
            errorWidget: (_, __, ___) => Container(
              color: const Color(0xFFEEEEEE),
              child: const Icon(Icons.broken_image_outlined, color: Color(0xFFCCCCCC)),
            ),
          ),
          if (isVideo)
            const Positioned(
              top: 6,
              right: 6,
              child: Icon(Icons.videocam, color: Colors.white, size: 18),
            ),
          if (isCarousel)
            const Positioned(
              top: 6,
              right: 6,
              child: Icon(Icons.copy, color: Colors.white, size: 16),
            ),
        ],
      ),
    );
  }
}
