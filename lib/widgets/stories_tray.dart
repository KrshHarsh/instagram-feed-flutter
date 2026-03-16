// lib/widgets/stories_tray.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/post_model.dart';

class StoriesTray extends StatelessWidget {
  final List<StoryModel> stories;
  const StoriesTray({super.key, required this.stories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 106,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: stories.length,
        itemBuilder: (_, i) => _StoryItem(story: stories[i], isYours: i == 0),
      ),
    );
  }
}

class _StoryItem extends StatelessWidget {
  final StoryModel story;
  final bool isYours;
  const _StoryItem({required this.story, required this.isYours});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 6),
            SizedBox(
              width: 66,
              height: 66,
              child: Stack(alignment: Alignment.center, children: [
                if (!isYours)
                  Container(
                    width: 66,
                    height: 66,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: story.isSeen
                          ? null
                          : const LinearGradient(
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                              colors: [Color(0xFFFCAF45), Color(0xFFDD2A7B), Color(0xFF8134AF), Color(0xFF515BD4)],
                            ),
                      color: story.isSeen ? const Color(0xFFDBDBDB) : null,
                    ),
                  ),
                if (!isYours)
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                  ),
                ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: story.user.avatarUrl,
                    width: isYours ? 64 : 56,
                    height: isYours ? 64 : 56,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: const Color(0xFFEFEFEF)),
                    errorWidget: (_, __, ___) => Container(
                      color: const Color(0xFFEFEFEF),
                      child: const Icon(Icons.person, color: Color(0xFFBBBBBB)),
                    ),
                  ),
                ),
                if (isYours)
                  Positioned(
                    bottom: 1,
                    right: 1,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3797EF),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 13),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 5),
            SizedBox(
              width: 66,
              child: Text(
                story.user.username,
                style: TextStyle(
                  fontSize: 11,
                  color: story.isSeen && !isYours ? const Color(0xFF999999) : Colors.black,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
