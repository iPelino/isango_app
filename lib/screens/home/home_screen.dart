import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Academic';

  final List<String> _categories = [
    'Academic',
    'Career',
    'Sports',
    'Culture',
    'Clubs',
    'Wellness',
  ];

  final List<Map<String, String>> _events = [
    {
      'title': 'Student Union Leadership Summit 2024',
      'organization': 'Student Union',
      'date': 'Oct 15, 10:00 AM',
      'location': 'Student Center',
      'image':
          'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&h=200&fit=crop',
    },
    {
      'title': 'Fall Semester Career & Internship Fair',
      'organization': 'Career Services',
      'date': 'Oct 18, 9:00 AM',
      'location': 'Athletic Complex',
      'image':
          'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&h=200&fit=crop',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            color: AppColors.logisticsNavy,
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: Text(
          'Isango',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            color: AppColors.logisticsNavy,
            onPressed: () {
              // TODO: Open search
            },
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.page),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Featured Event Banner
                  _buildFeaturedEventBanner(),
                  const SizedBox(height: AppSpacing.lg),

                  // Category Chips
                  _buildCategoryChips(),
                  const SizedBox(height: AppSpacing.lg),

                  // Upcoming Events Header
                  Text(
                    'Upcoming Events',
                    style: AppTextStyles.headline.copyWith(
                      color: AppColors.nearBlackInk,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Event Cards
                  ..._events
                      .map((event) => _buildEventCard(event))
                      .toList()
                      .expand(
                        (widget) => [
                          widget,
                          const SizedBox(height: AppSpacing.md),
                        ],
                      )
                      .toList(),
                ],
              ),
            ),
            // Extra padding for bottom nav
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 0),
    );
  }

  Widget _buildFeaturedEventBanner() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF001142), Color(0xFF29428c)],
        ),
        borderRadius: BorderRadius.circular(AppRadii.card),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF001142).withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative background element
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Featured badge and bookmark
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.safetyOrange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.white, size: 14),
                          const SizedBox(width: AppSpacing.xxs),
                          Text(
                            'Featured',
                            style: AppTextStyles.label.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                        ),
                      ),
                      child: const Icon(
                        Icons.bookmark,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),

                // Event title
                Text(
                  'Annual Tech Symposium',
                  style: AppTextStyles.display.copyWith(
                    color: Colors.white,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),

                // Date and location
                Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      color: Color(0xFFB5C4FF),
                      size: 18,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      '2:00 PM - 5:00 PM',
                      style: AppTextStyles.body.copyWith(
                        color: const Color(0xFFB5C4FF),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: Color(0xFFB5C4FF),
                      size: 18,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      'Main Hall, North Campus',
                      style: AppTextStyles.body.copyWith(
                        color: const Color(0xFFB5C4FF),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                // Register button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.eventDetail);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.safetyOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      elevation: 4,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Register Now',
                          style: AppTextStyles.title.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        const Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ..._categories.map(
            (category) => Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: FilterChip(
                label: Text(category),
                selected: _selectedCategory == category,
                onSelected: (selected) {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
                labelStyle: AppTextStyles.title.copyWith(
                  color: _selectedCategory == category
                      ? AppColors.nearBlackInk
                      : AppColors.mutedOperationalInk,
                  fontSize: 14,
                ),
                backgroundColor: _selectedCategory == category
                    ? AppColors.paleSignalBlue
                    : AppColors.cardWhite,
                selectedColor: AppColors.paleSignalBlue,
                side: BorderSide(
                  color: _selectedCategory == category
                      ? Colors.transparent
                      : AppColors.softBorder,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(Map<String, String> event) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.eventDetail, arguments: event);
      },
      child: Material(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        clipBehavior: Clip.antiAlias,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.softBorder),
            borderRadius: BorderRadius.circular(AppRadii.card),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Event image
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: 120,
                    color: AppColors.softBorder,
                    child: Image.network(
                      event['image']!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.softBorder,
                          child: const Icon(Icons.image, size: 32),
                        );
                      },
                    ),
                  ),
                  // Bookmark button
                  Positioned(
                    top: AppSpacing.sm,
                    right: AppSpacing.sm,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.cardWhite.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.bookmark_outline,
                        color: AppColors.mutedOperationalInk,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
              // Event details
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event['title']!,
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.nearBlackInk,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      event['organization']!,
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.logisticsNavy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Icon(
                          Icons.event,
                          color: AppColors.mutedOperationalInk,
                          size: 16,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(event['date']!, style: AppTextStyles.bodyMuted),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: AppColors.mutedOperationalInk,
                          size: 16,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            event['location']!,
                            style: AppTextStyles.bodyMuted,
                            overflow: TextOverflow.ellipsis,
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

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColors.mistBackground,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header
            Container(
              color: AppColors.logisticsNavy,
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.paleSignalBlue,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person,
                      size: 30,
                      color: AppColors.logisticsNavy,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Faustin Nyukuri',
                    style: AppTextStyles.headline.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'faustin.nyukuri@student.edu',
                    style: AppTextStyles.bodyMuted.copyWith(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Menu Items
            _buildDrawerItem(
              context,
              icon: Icons.event,
              title: 'Events',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.events);
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.calendar_today,
              title: 'Calendar',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.calendar);
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.notifications,
              title: 'Reminders',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.reminders);
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.explore,
              title: 'Explore',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.explore);
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.bookmark,
              title: 'Saved Events',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.saved);
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.add_circle,
              title: 'Submit Event',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.submitEvent);
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.person,
              title: 'Profile',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.profile);
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.settings,
              title: 'Settings',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.settings);
              },
            ),
            const Divider(),
            _buildDrawerItem(
              context,
              icon: Icons.logout,
              title: 'Log Out',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.login,
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Icon(icon, color: AppColors.logisticsNavy, size: 24),
              const SizedBox(width: AppSpacing.md),
              Text(
                title,
                style: AppTextStyles.title.copyWith(
                  color: AppColors.logisticsNavy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
