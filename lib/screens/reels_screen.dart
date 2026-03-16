// lib/screens/reels_screen.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

const _reelThumbs = [
  'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
  'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=400&q=80',
  'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=400&q=80',
  'https://images.unsplash.com/photo-1518173946687-a4c8892bbd9f?w=400&q=80',
  'https://images.unsplash.com/photo-1540206395-68808572332f?w=400&q=80',
  'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=400&q=80',
];

const _reelUsers = [
  'alex.wanderer', 'luna_captures', 'marco.travels',
  'sofia_photos', 'the.real.jay', 'nadia.lens',
];

const _reelViews = ['1.2M', '847K', '2.1M', '456K', '3.4M', '912K'];

class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cellW = (w - 2) / 2;
    final cellH = cellW * 1.78; // 9:16 aspect

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: Row(children: [
              const Text(
                'Reels',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700, color: Colors.black),
              ),
              const Spacer(),
              const Icon(Icons.camera_alt_outlined, size: 26, color: Colors.black),
            ]),
          ),
          const Divider(height: 0, thickness: 0.3, color: Color(0xFFDBDBDB)),
          // Grid
          Expanded(
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
                childAspectRatio: 1 / 1.78,
              ),
              itemCount: _reelThumbs.length,
              itemBuilder: (_, i) => Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: _reelThumbs[i],
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: const Color(0xFFEEEEEE)),
                    errorWidget: (_, __, ___) => Container(color: const Color(0xFFEEEEEE)),
                  ),
                  // Gradient at bottom
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 80,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black87, Colors.transparent],
                        ),
                      ),
                    ),
                  ),
                  // Play icon
                  const Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 22),
                  ),
                  // View count
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Row(children: [
                      const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 16),
                      const SizedBox(width: 3),
                      Text(
                        _reelViews[i],
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ]),
                  ),
                  // Username
                  Positioned(
                    bottom: 26,
                    left: 8,
                    right: 8,
                    child: Text(
                      _reelUsers[i],
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
