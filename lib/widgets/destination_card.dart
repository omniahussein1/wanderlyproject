
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class DestinationCard extends StatelessWidget {
  final String name;
  final String country;
  final String image;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;

  const DestinationCard({
    super.key,
    required this.name,
    required this.country,
    required this.image,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 230,
        margin: const EdgeInsets.only(right: 16),
        child: Card(
          clipBehavior: Clip.antiAlias,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: Stack(
            children: [
              SizedBox(
                height: 280,
                width: double.infinity,
                child: Hero(
                  tag: name,
                  child: Image.network(
                    image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.teal.withOpacity(0.2),
                        child: const Icon(
                          Icons.landscape,
                          size: 55,
                          color: AppColors.teal,
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Dark gradient at the bottom
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 120,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.75),
                      ],
                    ),
                  ),
                ),
              ),

              // Favorite button
              Positioned(
                top: 12,
                right: 12,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    onPressed: onFavorite,
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isFavorite
                          ? Colors.red
                          : AppColors.navy,
                    ),
                  ),
                ),
              ),

              // Destination name and country
              Positioned(
                left: 16,
                bottom: 18,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: AppColors.orange,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          country,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
