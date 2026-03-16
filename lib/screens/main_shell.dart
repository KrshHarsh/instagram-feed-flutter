// lib/screens/main_shell.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/feed_provider.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_feed_screen.dart';
import 'explore_screen.dart';
import 'new_post_screen.dart';
import 'reels_screen.dart';
import 'profile_screen.dart';

class MainShell extends ConsumerWidget {
  const MainShell({super.key});

  static const _screens = [
    HomeFeedScreen(),
    ExploreScreen(),
    NewPostScreen(),
    ReelsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final idx = ref.watch(navIndexProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      // IndexedStack preserves state of all tabs — just like the real app
      body: IndexedStack(index: idx, children: _screens),
      bottomNavigationBar: const InstagramBottomNav(),
    );
  }
}
