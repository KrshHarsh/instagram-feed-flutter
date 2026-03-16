// lib/screens/profile_screen.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

const _profileImages = [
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
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (ctx, _) => [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(tabController: _tabCtrl),
            ),
          ],
          body: TabBarView(
            controller: _tabCtrl,
            children: [
              _PostsGrid(images: _profileImages),
              _PostsGrid(images: _profileImages.reversed.toList()),
              _PostsGrid(images: _profileImages.sublist(3)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top bar with username
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              const Icon(Icons.lock_outline, size: 16, color: Colors.black),
              const SizedBox(width: 6),
              const Text(
                'your_username',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.keyboard_arrow_down, size: 18, color: Colors.black),
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(Icons.add_box_outlined, size: 26, color: Colors.black),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {},
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(Icons.menu, size: 26, color: Colors.black),
                ),
              ),
            ],
          ),
        ),

        // Avatar + stats row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              // Avatar with story ring
              Container(
                width: 86,
                height: 86,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFFFCAF45), Color(0xFFDD2A7B), Color(0xFF8134AF), Color(0xFF515BD4)],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2.5),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200&q=80',
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(color: const Color(0xFFEFEFEF)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Stats
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _StatColumn(value: '${_profileImages.length}', label: 'Posts'),
                    _StatColumn(value: '12.4K', label: 'Followers'),
                    _StatColumn(value: '843', label: 'Following'),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Name + bio
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Name',
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: Colors.black),
              ),
              SizedBox(height: 2),
              Text(
                '📸 Photographer & traveler\n🌍 Exploring the world one shot at a time\n✉️ hello@yourname.com',
                style: TextStyle(fontSize: 13.5, color: Colors.black, height: 1.4),
              ),
              SizedBox(height: 4),
              Text(
                'linktr.ee/yourname',
                style: TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF00376B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        // Action buttons
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
          child: Row(
            children: [
              Expanded(
                child: _ProfileButton(label: 'Edit profile', onTap: () {}),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ProfileButton(label: 'Share profile', onTap: () {}),
              ),
              const SizedBox(width: 8),
              _ProfileButton(
                label: '',
                icon: Icons.person_add_outlined,
                onTap: () {},
                fixedWidth: 42,
              ),
            ],
          ),
        ),

        // Story highlights row
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: 5,
            itemBuilder: (_, i) => _HighlightItem(
              label: ['Travel', 'Food', 'Nature', 'Friends', 'Work'][i],
              imageUrl: _profileImages[i],
            ),
          ),
        ),
        const SizedBox(height: 4),
      ],
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String value;
  final String label;
  const _StatColumn({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.black),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: Colors.black),
        ),
      ],
    );
  }
}

class _ProfileButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  final double? fixedWidth;

  const _ProfileButton({
    required this.label,
    this.icon,
    required this.onTap,
    this.fixedWidth,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: fixedWidth,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0xFFEFEFEF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: icon != null
              ? Icon(icon, size: 18, color: Colors.black)
              : Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
        ),
      ),
    );
  }
}

class _HighlightItem extends StatelessWidget {
  final String label;
  final String imageUrl;
  const _HighlightItem({required this.label, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFDBDBDB), width: 1),
            ),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(color: const Color(0xFFEFEFEF)),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.black),
          ),
        ],
      ),
    );
  }
}

// ── Pinned tab bar ────────────────────────────────────────────────────────────
class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabController tabController;
  const _TabBarDelegate({required this.tabController});

  @override
  double get minExtent => 44;
  @override
  double get maxExtent => 44;

  @override
  Widget build(BuildContext ctx, double shrinkOffset, bool overlaps) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          const Divider(height: 0, thickness: 0.3, color: Color(0xFFDBDBDB)),
          TabBar(
            controller: tabController,
            indicatorColor: Colors.black,
            indicatorWeight: 1.5,
            labelColor: Colors.black,
            unselectedLabelColor: const Color(0xFF8E8E8E),
            tabs: const [
              Tab(icon: Icon(Icons.grid_on, size: 24)),
              Tab(icon: Icon(Icons.video_library_outlined, size: 24)),
              Tab(icon: Icon(Icons.person_pin_outlined, size: 24)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate old) => false;
}

// ── Posts grid ────────────────────────────────────────────────────────────────
class _PostsGrid extends StatelessWidget {
  final List<String> images;
  const _PostsGrid({required this.images});

  @override
  Widget build(BuildContext context) {
    final size = (MediaQuery.of(context).size.width - 2) / 3;
    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 1,
        mainAxisSpacing: 1,
        childAspectRatio: 1,
      ),
      itemCount: images.length,
      itemBuilder: (_, i) => CachedNetworkImage(
        imageUrl: images[i],
        fit: BoxFit.cover,
        width: size,
        height: size,
        placeholder: (_, __) => Container(color: const Color(0xFFEEEEEE)),
        errorWidget: (_, __, ___) => Container(
          color: const Color(0xFFEEEEEE),
          child: const Icon(Icons.broken_image_outlined, color: Color(0xFFCCCCCC)),
        ),
      ),
    );
  }
}
