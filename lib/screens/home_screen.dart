import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/app_colors.dart';
import '../models/destination_model.dart';
import '../services/favorites_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  String selectedCategory = 'All';
  String searchQuery = '';
  int selectedNav = 0;
  int currentPage = 0;

  final PageController _pageController =
  PageController(viewportFraction: 0.86);

  final List<String> categories = [
    'All',
    'Beach',
    'Nature',
    'City',
    'Adventure',
  ];

  final Map<String, IconData> categoryIcons = {
    'All': Icons.apps_rounded,
    'Beach': Icons.beach_access_rounded,
    'Nature': Icons.park_rounded,
    'City': Icons.location_city_rounded,
    'Adventure': Icons.terrain_rounded,
  };

  final List<Map<String, String>> destinations = [
    {
      'id': '1',
      'name': 'Santorini',
      'country': 'Greece',
      'category': 'Beach',
      'image':
      'https://images.unsplash.com/photo-1533105079780-92b9be482077?w=800',
      'description':
      'Discover the beautiful white houses and blue domes of Santorini.',
      'bestTime': 'May - September',
      'location': 'Aegean Sea, Greece',
    },
    {
      'id': '2',
      'name': 'Bali',
      'country': 'Indonesia',
      'category': 'Nature',
      'image':
      'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
      'description':
      'Explore tropical beaches, green rice terraces and amazing temples.',
      'bestTime': 'April - October',
      'location': 'Indonesia',
    },
    {
      'id': '3',
      'name': 'Paris',
      'country': 'France',
      'category': 'City',
      'image':
      'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=800',
      'description':
      'Experience the romantic streets and iconic landmarks of Paris.',
      'bestTime': 'April - June',
      'location': 'France',
    },
    {
      'id': '4',
      'name': 'Switzerland',
      'country': 'Europe',
      'category': 'Adventure',
      'image':
      'https://images.unsplash.com/photo-1531366936337-7c912a4589a7?w=800',
      'description':
      'Enjoy breathtaking mountains, lakes and peaceful landscapes.',
      'bestTime': 'June - September',
      'location': 'Central Europe',
    },
    {
      'id': '5',
      'name': 'Maldives',
      'country': 'Maldives',
      'category': 'Beach',
      'image':
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1000',
      'description':
      'Crystal clear water, white sand and overwater villas in paradise.',
      'bestTime': 'November - April',
      'location': 'Indian Ocean',
    },
    {
      'id': '6',
      'name': 'Tokyo',
      'country': 'Japan',
      'category': 'City',
      'image':
      'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=1000',
      'description':
      'A city where neon lights, culture and amazing food meet.',
      'bestTime': 'March - May',
      'location': 'Honshu, Japan',
    },
    {
      'id': '7',
      'name': 'Dubai',
      'country': 'UAE',
      'category': 'City',
      'image':
      'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=1000',
      'description':
      'Futuristic skyline, luxury shopping and desert adventures.',
      'bestTime': 'November - March',
      'location': 'Arabian Gulf, UAE',
    },
    {
      'id': '8',
      'name': 'Rome',
      'country': 'Italy',
      'category': 'City',
      'image':
      'https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=1000',
      'description':
      'Walk through thousands of years of history and delicious cuisine.',
      'bestTime': 'April - June',
      'location': 'Lazio, Italy',
    },
    {
      'id': '9',
      'name': 'Iceland',
      'country': 'Iceland',
      'category': 'Adventure',
      'image':
      'https://images.unsplash.com/photo-1504893524553-b855bce32c67?w=1000',
      'description':
      'Waterfalls, glaciers and the magical northern lights.',
      'bestTime': 'June - August',
      'location': 'North Atlantic',
    },
    {
      'id': '10',
      'name': 'Machu Picchu',
      'country': 'Peru',
      'category': 'Adventure',
      'image':
      'https://images.unsplash.com/photo-1526392060635-9d6019884377?w=1000',
      'description':
      'Hike to the ancient Incan city hidden high in the Andes.',
      'bestTime': 'May - September',
      'location': 'Cusco Region, Peru',
    },
    {
      'id': '11',
      'name': 'Cappadocia',
      'country': 'Turkey',
      'category': 'Adventure',
      'image':
      'https://images.unsplash.com/photo-1570939274717-7eda259b50ed?w=1000',
      'description':
      'Fly over fairy chimneys in a hot air balloon at sunrise.',
      'bestTime': 'April - June',
      'location': 'Central Anatolia, Turkey',
    },
    {
      'id': '12',
      'name': 'Giza',
      'country': 'Egypt',
      'category': 'Adventure',
      'image':
      'https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?w=1000',
      'description':
      'Stand in front of the Great Pyramids, wonders of the ancient world.',
      'bestTime': 'October - April',
      'location': 'Giza, Egypt',
    },
    {
      'id': '13',
      'name': 'Banff',
      'country': 'Canada',
      'category': 'Nature',
      'image':
      'https://images.unsplash.com/photo-1503614472-8c93d56e92ce?w=1000',
      'description':
      'Turquoise lakes and snowy peaks in the Canadian Rockies.',
      'bestTime': 'June - September',
      'location': 'Alberta, Canada',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get filteredDestinations {
    final query = searchQuery.trim().toLowerCase();

    return destinations.where((destination) {
      final matchesSearch =
          destination['name']!.toLowerCase().contains(query) ||
              destination['country']!.toLowerCase().contains(query);

      final matchesCategory = selectedCategory == 'All' ||
          destination['category'] == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _jumpToFirst() {
    if (_pageController.hasClients) {
      _pageController.jumpToPage(0);
    }
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  Destination createDestination(Map<String, String> data) {
    return Destination(
      id: data['id']!,
      name: data['name']!,
      country: data['country']!,
      category: data['category']!,
      image: data['image']!,
      description: data['description']!,
      bestTime: data['bestTime']!,
      location: data['location']!,
    );
  }

  void openDetails(Map<String, String> data) {
    FocusScope.of(context).unfocus();
    final destination = createDestination(data);

    Navigator.pushNamed(
      context,
      '/details',
      arguments: destination,
    );
  }

  void handleFavorite(Map<String, String> data) {
    final destination = createDestination(data);
    final wasFavorite = FavoritesService.isFavorite(destination.id);

    FavoritesService.toggleFavorite(destination);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.navy,
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          duration: const Duration(seconds: 1),
          content: Row(
            children: [
              Icon(
                wasFavorite
                    ? Icons.heart_broken_rounded
                    : Icons.favorite_rounded,
                color: AppColors.orange,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  wasFavorite
                      ? '${destination.name} removed from favorites'
                      : '${destination.name} added to favorites',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: ScrollConfiguration(
            behavior: const _DragScrollBehavior(),
            child: SafeArea(
              top: false,
              bottom: false,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => FocusScope.of(context).unfocus(),
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 26),
                      _buildSectionTitle('Categories'),
                      const SizedBox(height: 14),
                      _buildCategories(),
                      const SizedBox(height: 26),
                      _buildPopularHeader(),
                      const SizedBox(height: 16),
                      _buildDestinations(),
                      const SizedBox(height: 28),
                      _buildBanner(),
                    ],
                  ),
                ),
              ),
            )),
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  // ---------------------------------------------------------------- Header

  Widget _buildHeader() {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.navy,
            Color.lerp(AppColors.navy, AppColors.teal, 0.6)!,
          ],
        ),
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(36),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withAlpha(70),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -50,
            right: -40,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withAlpha(18),
              ),
            ),
          ),
          Positioned(
            bottom: -70,
            left: -50,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.orange.withAlpha(40),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(top: topPadding + 14, bottom: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top row: logo + title centered, bell on the right
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    height: 46,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.orange,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.travel_explore_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Wanderly',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: _CircleIconButton(
                            icon: Icons.notifications_none_rounded,
                            onTap: () {
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    backgroundColor: AppColors.navy,
                                    margin: const EdgeInsets.fromLTRB(
                                        20, 0, 20, 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    content: const Text(
                                      'Welcome to Wanderly!',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 26),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Where do you want\nto go next?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 31,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Discover places you will love.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withAlpha(200),
                      fontSize: 14.5,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                _buildSearchBar(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------- Search

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.navy.withAlpha(18),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          textInputAction: TextInputAction.search,
          onChanged: (value) {
            setState(() {
              searchQuery = value;
              currentPage = 0;
            });
            _jumpToFirst();
          },
          style: const TextStyle(
            color: AppColors.navy,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: 'Search destination or country',
            hintStyle: TextStyle(
              color: AppColors.grey.withAlpha(200),
              fontSize: 14.5,
            ),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppColors.teal,
              size: 24,
            ),
            suffixIcon: searchQuery.isEmpty
                ? null
                : IconButton(
              icon: const Icon(
                Icons.close_rounded,
                color: AppColors.grey,
                size: 20,
              ),
              onPressed: () {
                _searchController.clear();
                setState(() {
                  searchQuery = '';
                  currentPage = 0;
                });
                _jumpToFirst();
              },
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 17),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------ Categories

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.navy,
          fontSize: 19,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.2,
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = category;
                currentPage = 0;
              });
              _jumpToFirst();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.teal : AppColors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: (isSelected ? AppColors.teal : AppColors.navy)
                        .withAlpha(isSelected ? 70 : 14),
                    blurRadius: isSelected ? 14 : 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    categoryIcons[category],
                    size: 18,
                    color: isSelected ? Colors.white : AppColors.teal,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    category,
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.navy,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------- Destinations

  Widget _buildPopularHeader() {
    final count = filteredDestinations.length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text(
            'Popular Destinations',
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 19,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
          Text(
            '$count ${count == 1 ? 'place' : 'places'}',
            style: const TextStyle(
              color: AppColors.teal,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinations() {
    final screenHeight = MediaQuery.of(context).size.height;
    final cardHeight = (screenHeight * 0.56).clamp(400.0, 560.0);

    return ValueListenableBuilder<List<Destination>>(
      valueListenable: FavoritesService.favorites,
      builder: (context, favoriteList, child) {
        final filtered = filteredDestinations;

        if (filtered.isEmpty) {
          return _buildEmptyState();
        }

        return Column(
          children: [
            SizedBox(
              height: cardHeight,
              child: PageView.builder(
                controller: _pageController,
                physics: const BouncingScrollPhysics(),
                itemCount: filtered.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final destination = filtered[index];

                  final isFavorite = favoriteList.any(
                        (item) => item.id == destination['id'],
                  );

                  return AnimatedScale(
                    scale: index == currentPage ? 1.0 : 0.93,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),
                      child: _DestinationTile(
                        name: destination['name']!,
                        country: destination['country']!,
                        category: destination['category']!,
                        image: destination['image']!,
                        description: destination['description']!,
                        bestTime: destination['bestTime']!,
                        isFavorite: isFavorite,
                        onFavorite: () => handleFavorite(destination),
                        onTap: () => openDetails(destination),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            _buildPager(filtered.length),
          ],
        );
      },
    );
  }

  Widget _buildPager(int total) {
    final page = currentPage.clamp(0, total - 1);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _PagerButton(
          icon: Icons.arrow_back_ios_new_rounded,
          enabled: page > 0,
          onTap: () => _goToPage(page - 1),
        ),
        const SizedBox(width: 16),
        Text(
          '${page + 1} / $total',
          style: const TextStyle(
            color: AppColors.navy,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 16),
        _PagerButton(
          icon: Icons.arrow_forward_ios_rounded,
          enabled: page < total - 1,
          onTap: () => _goToPage(page + 1),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      height: 220,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.teal.withAlpha(25),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: AppColors.teal,
              size: 34,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'No destinations found',
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Try a different name or category.',
            style: TextStyle(color: AppColors.grey, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------- Banner

  Widget _buildBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.navy, AppColors.navy.withAlpha(215)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withAlpha(60),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.orange.withAlpha(40),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.flight_takeoff_rounded,
              color: AppColors.orange,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your next adventure awaits!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Save your favorite places and plan your trip.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------- Bottom Nav Bar

  Widget _buildBottomNav() {
    const items = <_NavData>[
      _NavData(Icons.explore_outlined, Icons.explore_rounded, 'Explore'),
      _NavData(
        Icons.favorite_border_rounded,
        Icons.favorite_rounded,
        'Favorites',
      ),
      _NavData(Icons.person_outline_rounded, Icons.person_rounded, 'Profile'),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
        child: Container(
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: AppColors.navy.withAlpha(90),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ValueListenableBuilder<List<Destination>>(
            valueListenable: FavoritesService.favorites,
            builder: (context, favs, _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: List.generate(items.length, (index) {
                  return _NavItem(
                    data: items[index],
                    selected: selectedNav == index,
                    badge: index == 1 ? favs.length : 0,
                    onTap: () {
                      if (index == 0) {
                        setState(() {
                          selectedNav = 0;
                        });
                      } else if (index == 1) {
                        Navigator.pushNamed(context, '/favorites');
                      } else if (index == 2) {
                        Navigator.pushNamed(context, '/profile');
                      }
                    },
                  );
                }),
              );
            },
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// Reusable widgets
// =========================================================================

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.navy.withAlpha(18),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, color: AppColors.navy, size: 24),
              Positioned(
                top: 12,
                right: 13,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DestinationTile extends StatelessWidget {
  final String name;
  final String country;
  final String category;
  final String image;
  final String description;
  final String bestTime;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;

  const _DestinationTile({
    required this.name,
    required this.country,
    required this.category,
    required this.image,
    required this.description,
    required this.bestTime,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withAlpha(40),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Material(
          color: AppColors.navy,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Image
                Image.network(
                  image,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Container(
                      color: AppColors.navy.withAlpha(30),
                      child: const Center(
                        child: SizedBox(
                          width: 26,
                          height: 26,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: AppColors.teal,
                          ),
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stack) => Container(
                    color: AppColors.navy.withAlpha(30),
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: AppColors.grey,
                        size: 36,
                      ),
                    ),
                  ),
                ),

                // Gradient for text readability
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.45, 1.0],
                      colors: [
                        Colors.black.withAlpha(60),
                        Colors.transparent,
                        Colors.black.withAlpha(205),
                      ],
                    ),
                  ),
                ),

                // Category chip
                Positioned(
                  top: 14,
                  left: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(60),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withAlpha(70)),
                    ),
                    child: Text(
                      category,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                // Favorite button
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: onFavorite,
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(235),
                        shape: BoxShape.circle,
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          key: ValueKey(isFavorite),
                          color: isFavorite
                              ? Colors.redAccent
                              : AppColors.navy,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ),

                // Bottom info
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_rounded,
                            color: AppColors.orange,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              country,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13.5,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(45),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.wb_sunny_rounded,
                              color: Colors.white,
                              size: 15,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              bestTime,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PagerButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _PagerButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: enabled ? 1 : 0.35,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.navy.withAlpha(18),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, size: 16, color: AppColors.navy),
        ),
      ),
    );
  }
}

/// Lets lists be dragged with mouse / trackpad too (Web, Windows, emulator),
/// not just with touch.
class _DragScrollBehavior extends MaterialScrollBehavior {
  const _DragScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.stylus,
    PointerDeviceKind.trackpad,
  };
}

class _NavData {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavData(this.icon, this.activeIcon, this.label);
}

class _NavItem extends StatelessWidget {
  final _NavData data;
  final bool selected;
  final int badge;
  final VoidCallback onTap;

  const _NavItem({
    required this.data,
    required this.selected,
    required this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 18 : 14,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.teal : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: selected
              ? [
            BoxShadow(
              color: AppColors.teal.withAlpha(90),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ]
              : const [],
        ),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    selected ? data.activeIcon : data.icon,
                    size: 24,
                    color: selected
                        ? Colors.white
                        : Colors.white.withAlpha(150),
                  ),
                  if (badge > 0)
                    Positioned(
                      top: -5,
                      right: -7,
                      child: Container(
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.orange,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.navy,
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          '$badge',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              if (selected) ...[
                const SizedBox(width: 8),
                Text(
                  data.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}