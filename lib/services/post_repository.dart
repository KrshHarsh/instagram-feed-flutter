// lib/services/post_repository.dart

import '../models/post_model.dart';

const List<String> _imagePool = [
  'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=900&q=80',
  'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=900&q=80',
  'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=900&q=80',
  'https://images.unsplash.com/photo-1518173946687-a4c8892bbd9f?w=900&q=80',
  'https://images.unsplash.com/photo-1540206395-68808572332f?w=900&q=80',
  'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=900&q=80',
  'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?w=900&q=80',
  'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=900&q=80',
  'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=900&q=80',
  'https://images.unsplash.com/photo-1682686581498-5e85c7228119?w=900&q=80',
  'https://images.unsplash.com/photo-1682687220742-aba13b6e50ba?w=900&q=80',
  'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?w=900&q=80',
  'https://images.unsplash.com/photo-1504701954957-2010ec3bcec1?w=900&q=80',
  'https://images.unsplash.com/photo-1502082553048-f009c37129b9?w=900&q=80',
  'https://images.unsplash.com/photo-1511884642898-4c92249e20b6?w=900&q=80',
];

const List<String> _avatarPool = [
  'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&q=80',
  'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&q=80',
  'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=150&q=80',
  'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&q=80',
  'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&q=80',
  'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=150&q=80',
  'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&q=80',
  'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150&q=80',
  'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=150&q=80',
  'https://images.unsplash.com/photo-1463453091185-61582044d556?w=150&q=80',
];

const List<String> _usernames = [
  'alex.wanderer', 'luna_captures', 'marco.travels', 'sofia_photos',
  'the.real.jay', 'nadia.lens', 'carlos_vida', 'emma.moments',
  'kai_adventures', 'priya.clicks',
];

const List<String> _captions = [
  '✨ Every sunset is an opportunity to reset. Golden hour hits different when you\'re truly present 🌅 #GoldenHour #Travel #Wanderlust',
  'Found this hidden gem on my morning hike 🏔️ Nature never disappoints. Sometimes you just need to go outside and breathe.',
  'Living for these peaceful moments ☁️ Life is short, make it sweet. Tag someone who needs a vacation 👇',
  'The mountains are calling and I must go 🗻 Who else is addicted to that fresh mountain air? #Adventure #Nature',
  'Chasing waterfalls and good vibes only 💧 This place completely blew my mind. Drop a 🔥 if you want the location!',
  'New city, same soul ✈️ Every place teaches you something new about yourself. Love the journey so much.',
  'Early morning light > everything else 🌤️ Set your alarm for sunrise at least once in your life. Totally worth it.',
  'Coffee + good views = the perfect morning ☕ Simple pleasures are truly the best. What\'s your morning routine?',
  'This view deserves more than just a photo 😍 Standing here made me realize how small our problems really are.',
  'Road trips and long conversations 🚗 The best memories are made on completely unplanned adventures. You in?',
];

const List<String> _timeAgoList = [
  '2 minutes ago', '15 minutes ago', '1 hour ago', '3 hours ago',
  '5 hours ago', '8 hours ago', '12 hours ago', '1 day ago', '2 days ago',
];

const List<String> _likedByNames = [
  'alex.wanderer', 'luna_captures', 'marco.travels', 'sofia_photos',
  'the.real.jay', 'nadia.lens',
];

class PostRepository {
  static int _counter = 0;

  Future<List<PostModel>> fetchPosts({int page = 0, int pageSize = 10}) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    return List.generate(pageSize, (i) {
      final g = page * pageSize + i;
      final uIdx = g % _usernames.length;
      final aIdx = g % _avatarPool.length;
      final isCarousel = g % 3 == 0;
      final imgs = isCarousel
          ? [
              _imagePool[(g * 2) % _imagePool.length],
              _imagePool[(g * 2 + 1) % _imagePool.length],
              _imagePool[(g * 2 + 2) % _imagePool.length],
            ]
          : [_imagePool[g % _imagePool.length]];
      _counter++;
      return PostModel(
        id: 'post_${page}_${i}_$_counter',
        user: UserModel(
          id: 'u_$uIdx',
          username: _usernames[uIdx],
          avatarUrl: _avatarPool[aIdx],
          hasStory: g % 4 != 0,
          hasSeenStory: g % 7 == 0,
          isVerified: g % 5 == 0,
        ),
        imageUrls: imgs,
        caption: _captions[g % _captions.length],
        likedByPreviews: [_likedByNames[g % _likedByNames.length]],
        likeCount: 1000 + (g * 137) % 49000,
        commentCount: 10 + (g * 23) % 900,
        timeAgo: _timeAgoList[g % _timeAgoList.length],
      );
    });
  }

  Future<List<StoryModel>> fetchStories() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List.generate(14, (i) {
      return StoryModel(
        id: 'story_$i',
        user: UserModel(
          id: 'su_$i',
          username: i == 0 ? 'Your Story' : _usernames[i % _usernames.length],
          avatarUrl: _avatarPool[i % _avatarPool.length],
          hasStory: true,
          hasSeenStory: i > 5,
        ),
        isSeen: i > 5,
      );
    });
  }
}
