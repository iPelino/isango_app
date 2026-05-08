import 'package:flutter/material.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final List<Map<String, String>> _categories = [
    {'name': 'Academic', 'icon': '🎓'},
    {'name': 'Career', 'icon': '💼'},
    {'name': 'Sports', 'icon': '⚽'},
    {'name': 'Culture', 'icon': '🎭'},
    {'name': 'Clubs', 'icon': '🤝'},
    {'name': 'Wellness', 'icon': '💪'},
    {'name': 'Arts', 'icon': '🎨'},
    {'name': 'Technology', 'icon': '💻'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: AppColors.logisticsNavy,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Explore',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [const SizedBox(width: 48)],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(AppSpacing.page),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
        ),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          return Container(
            decoration: BoxDecoration(
              color: AppColors.cardWhite,
              borderRadius: BorderRadius.circular(AppRadii.card),
              border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(AppRadii.card),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      category['icon'] ?? '',
                      style: const TextStyle(fontSize: 40),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      category['name'] ?? '',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.logisticsNavy,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 0),
    );
  }
}
