import 'package:flutter/material.dart';

void main() {
  runApp(const PrimeVideoApp());
}

final ThemeData primeTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF0F171E),
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF00A8E1),
    surface: Color(0xFF1A242F),
  ),
  fontFamily: 'Nunito',
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontFamily: 'BebasNeue',
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    titleLarge: TextStyle(
      fontFamily: 'BebasNeue',
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    titleMedium: TextStyle(
      fontFamily: 'Nunito',
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Nunito',
      fontSize: 12,
      color: Color(0xFFAAAAAA),
    ),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF0F171E),
    elevation: 0,
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF0F171E),
    selectedItemColor: Color(0xFF00A8E1),
    unselectedItemColor: Color(0xFF666666),
    type: BottomNavigationBarType.fixed,
  ),
);

class PrimeVideoApp extends StatelessWidget {
  const PrimeVideoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prime Video',
      theme: primeTheme,
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class AppRoutes {
  static const home = '/';
  static const detail = '/detail';
}

final Map<String, String> categories = {
  'all': 'All',
  'tv': 'TV Shows',
  'movies': 'Movies',
  'new': 'New and Popular',
};

final List<Map<String, dynamic>> topPicksSection = [
  {
    'title': 'The Boys',
    'badge': 'AMAZON ORIGINAL',
    'image': 'assets/images/the_boys.jpg',
    'color': const Color(0xFF8B0000),
    'accentColor': const Color(0xFFCC0000),
  },
];

final List<Map<String, dynamic>> mostPopularShows = [
  {
    'title': 'Good Omens',
    'badge': 'AMAZON ORIGINAL',
    'image': 'assets/images/good_omens.jpg',
    'color': const Color(0xFFB8860B),
    'accentColor': const Color(0xFFDAA520),
  },
  {
    'title': 'The Underground Railroad',
    'badge': 'AMAZON ORIGINAL',
    'image': 'assets/images/underground_railroad.jpg',
    'color': const Color(0xFF2F4F4F),
    'accentColor': const Color(0xFF708090),
  },
];

final List<Map<String, dynamic>> top10Shows = [
  {
    'title': 'Bosch',
    'badge': 'AMAZON ORIGINAL',
    'image': 'assets/images/bosch.jpg',
    'color': const Color(0xFF1C2833),
    'accentColor': const Color(0xFF3498DB),
    'rank': '1',
  },
  {
    'title': 'Diabolical',
    'badge': 'AMAZON ORIGINAL',
    'image': 'assets/images/diabolical.jpg',
    'color': const Color(0xFF1A1A2E),
    'accentColor': const Color(0xFF9B59B6),
    'rank': '2',
  },
];

final List<Map<String, dynamic>> basedOnWatch = [
  {
    'title': 'Man in the High Castle',
    'badge': 'AMAZON ORIGINAL',
    'image': 'assets/images/high_castle.jpg',
    'color': const Color(0xFF2C3E50),
    'accentColor': const Color(0xFF95A5A6),
  },
  {
    'title': 'Goliath',
    'badge': 'AMAZON ORIGINAL',
    'image': 'assets/images/goliath.jpg',
    'color': const Color(0xFF1B2631),
    'accentColor': const Color(0xFFE74C3C),
  },
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedNav = 0;
  String _selectedCategory = 'all';
  bool _freeToMe = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F171E),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            _buildFilterBar(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildResultsCount(),
                  _buildTopPicksSection(),
                  _buildMostPopularSection(),
                  _buildTop10Section(),
                  _buildBasedOnWatchSection(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          _PrimeLogo(),
          const Spacer(),
          _FreeToMeToggle(
            value: _freeToMe,
            onChanged: (v) => setState(() => _freeToMe = v),
          ),
          const SizedBox(width: 8),
          _FilterChip(),
          const SizedBox(width: 12),
          const Icon(Icons.cast, color: Color(0xFF00A8E1), size: 22),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: categories.entries.map((entry) {
          final selected = _selectedCategory == entry.key;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = entry.key),
            child: Container(
              margin: const EdgeInsets.only(right: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selected
                        ? const Color(0xFF00A8E1)
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                entry.value,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14,
                  fontWeight:
                      selected ? FontWeight.w700 : FontWeight.normal,
                  color: selected ? Colors.white : const Color(0xFF888888),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildResultsCount() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(12, 10, 12, 4),
      child: Text(
        '111 videos found',
        style: TextStyle(
          fontFamily: 'Nunito',
          fontSize: 12,
          color: Color(0xFF888888),
        ),
      ),
    );
  }

  Widget _buildTopPicksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(title: 'Top Picks Based on Filter'),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: topPicksSection.length,
            itemBuilder: (context, index) {
              return _HeroBannerCard(item: topPicksSection[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMostPopularSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        const _SectionHeader(title: 'Most Popular TV Shows'),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: mostPopularShows.length,
            itemBuilder: (context, index) {
              return _ShowCard(item: mostPopularShows[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTop10Section() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        const _SectionHeader(title: 'Top 10 TV Shows in the U.S.'),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: top10Shows.length,
            itemBuilder: (context, index) {
              return _ShowCard(item: top10Shows[index], showRank: true);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBasedOnWatchSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        const _SectionHeader(title: 'TV Shows Based on Previous Watch'),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: basedOnWatch.length,
            itemBuilder: (context, index) {
              return _ShowCard(item: basedOnWatch[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedNav,
      onTap: (i) => setState(() => _selectedNav = i),
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined), label: 'Store'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(
            icon: Icon(Icons.download_outlined), label: 'Downloads'),
        BottomNavigationBarItem(
            icon: Icon(Icons.person_outline), label: 'My Stuff'),
      ],
    );
  }
}

// ─── WIDGETS ─────────────────────────────────────────────────────────────────

class _PrimeLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.play_circle_fill, color: Color(0xFF00A8E1), size: 22),
        const SizedBox(width: 4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              'prime',
              style: TextStyle(
                fontFamily: 'BebasNeue',
                fontSize: 16,
                color: Color(0xFF00A8E1),
                letterSpacing: 2,
              ),
            ),
            Text(
              'video',
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 9,
                color: Colors.white70,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FreeToMeToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _FreeToMeToggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Free to me',
          style: TextStyle(
              fontFamily: 'Nunito', fontSize: 11, color: Colors.white70),
        ),
        const SizedBox(width: 4),
        Transform.scale(
          scale: 0.7,
          child: Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF00A8E1),
            activeTrackColor: const Color(0xFF004D66),
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF00A8E1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check, color: Colors.white, size: 12),
          SizedBox(width: 4),
          Text(
            'Filter',
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 11,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'BebasNeue',
              fontSize: 16,
              letterSpacing: 0.5,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: Colors.white, size: 18),
        ],
      ),
    );
  }
}

BoxDecoration _cardDecoration({
  required Map<String, dynamic> item,
  double radius = 6,
}) {
  final hasImage = item['image'] != null;
  if (hasImage) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      image: DecorationImage(
        image: AssetImage(item['image'] as String),
        fit: BoxFit.cover,
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.35),
          BlendMode.darken,
        ),
      ),
    );
  }
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        item['accentColor'] as Color,
        item['color'] as Color,
        const Color(0xFF0A0A0A),
      ],
    ),
  );
}

class _HeroBannerCard extends StatelessWidget {
  final Map<String, dynamic> item;
  const _HeroBannerCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width - 24,
      height: 220,
      margin: const EdgeInsets.only(right: 12),
      decoration: _cardDecoration(item: item, radius: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _AmazonOriginalBadge(),
            const Spacer(),
            Text(
              item['title'] as String,
              style: const TextStyle(
                fontFamily: 'BebasNeue',
                fontSize: 48,
                color: Colors.white,
                letterSpacing: 1,
                height: 0.95,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _ActionButton(
                    icon: Icons.play_arrow,
                    label: 'WATCH NOW',
                    filled: true),
                const SizedBox(width: 8),
                _PrimeVideoBadge(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ShowCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final bool showRank;

  const _ShowCard({required this.item, this.showRank = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 160,
      margin: const EdgeInsets.only(right: 10),
      decoration: _cardDecoration(item: item),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _AmazonOriginalBadge(small: true),
                const Spacer(),
                Text(
                  item['title'] as String,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'BebasNeue',
                    fontSize: 16,
                    color: Colors.white,
                    letterSpacing: 0.5,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
          if (showRank && item['rank'] != null)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Color(0xFF00A8E1),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  item['rank'] as String,
                  style: const TextStyle(
                    fontFamily: 'BebasNeue',
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _AmazonOriginalBadge extends StatelessWidget {
  final bool small;
  const _AmazonOriginalBadge({this.small = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: small ? 5 : 6, vertical: small ? 2 : 2),
      decoration: BoxDecoration(
        color: const Color(0xFF00A8E1).withOpacity(0.2),
        borderRadius: BorderRadius.circular(3),
        border: Border.all(
          color: const Color(0xFF00A8E1).withOpacity(0.5),
          width: 0.5,
        ),
      ),
      child: Text(
        'AMAZON ORIGINAL',
        style: TextStyle(
          fontFamily: 'Nunito',
          fontSize: small ? 7 : 9,
          color: const Color(0xFF00A8E1),
          letterSpacing: 0.8,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool filled;

  const _ActionButton(
      {required this.icon, required this.label, this.filled = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: filled ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: filled ? Colors.white : Colors.white54,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: filled ? Colors.black : Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: filled ? Colors.black : Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimeVideoBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF00A8E1).withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
        border:
            Border.all(color: const Color(0xFF00A8E1), width: 0.5),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.play_circle_fill,
              color: Color(0xFF00A8E1), size: 12),
          SizedBox(width: 4),
          Text(
            'prime video',
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 10,
              color: Color(0xFF00A8E1),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}