
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../widgets/destination_card.dart';
import '../models/destination_model.dart';
import '../services/favorites_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'All';
  String searchQuery = '';
  int selectedNav = 0;

  final List<String> categories = [
    'All',
    'Beach',
    'Nature',
    'City',
    'Adventure',
  ];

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
  ];

  List<Map<String, String>> get filteredDestinations {
    return destinations.where((destination) {
      final matchesSearch =
          destination['name']!
              .toLowerCase()
              .contains(searchQuery.toLowerCase()) ||
              destination['country']!
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase());

      final matchesCategory =
          selectedCategory == 'All' ||
              destination['category'] == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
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
    final destination = createDestination(data);

    Navigator.pushNamed(
      context,
      '/details',
      arguments: destination,
    );
  }

  void handleFavorite(Map<String, String> data) {
    final destination = createDestination(data);
    final wasFavorite =
    FavoritesService.isFavorite(destination.id);

    FavoritesService.toggleFavorite(destination);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasFavorite
              ? '${destination.name} removed from favorites'
              : '${destination.name} added to favorites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Wanderly',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Discover. Explore. Travel.',
              style: TextStyle(
                color: AppColors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Welcome to Wanderly!'),
                ),
              );
            },
            icon: const Icon(
              Icons.notifications_none,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Padding(
                padding: EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Explore the world!',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Find your next favorite destination.',
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              // Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search destinations...',
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.teal,
                    ),
                    filled: true,
                    fillColor: AppColors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Categories
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Categories',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 42,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected =
                        selectedCategory == category;

                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                        selectedColor: AppColors.teal,
                        backgroundColor: AppColors.white,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? AppColors.white
                              : AppColors.navy,
                          fontWeight: FontWeight.w600,
                        ),
                        side: BorderSide.none,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              // Popular destinations
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Popular Destinations',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              ValueListenableBuilder<List<Destination>>(
                valueListenable: FavoritesService.favorites,
                builder: (context, favoriteList, child) {
                  final filtered = filteredDestinations;

                  if (filtered.isEmpty) {
                    return const SizedBox(
                      height: 200,
                      child: Center(
                        child: Text('No destinations found.'),
                      ),
                    );
                  }

                  return SizedBox(
                    height: 280,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final destination = filtered[index];

                        final isFavorite = favoriteList.any(
                              (item) => item.id == destination['id'],
                        );

                        return Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: DestinationCard(
                            name: destination['name']!,
                            country: destination['country']!,
                            image: destination['image']!,
                            isFavorite: isFavorite,
                            onFavorite: () {
                              handleFavorite(destination);
                            },
                            onTap: () {
                              openDetails(destination);
                            },
                          ),
                        );
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 25),

              // Bottom information
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.flight_takeoff,
                      color: AppColors.orange,
                      size: 35,
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your next adventure awaits!',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Explore new places and plan your next trip.',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 12,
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

      // Bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedNav,
        selectedItemColor: AppColors.teal,
        unselectedItemColor: AppColors.grey,
        backgroundColor: AppColors.white,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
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
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
