import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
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
    {
      'title': 'Football Game: Home vs Away',
      'organization': 'Athletics',
      'date': 'Oct 22, 2:00 PM',
      'location': 'Stadium',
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: AppColors.logisticsNavy,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Events',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [const SizedBox(width: 48)],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.page),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Filter
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: FilterChip(
                        label: Text(category),
                        selected: _selectedCategory == category,
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                        backgroundColor: AppColors.cardWhite,
                        selectedColor: AppColors.logisticsNavy,
                        labelStyle: AppTextStyles.label.copyWith(
                          color: _selectedCategory == category
                              ? AppColors.cardWhite
                              : AppColors.logisticsNavy,
                        ),
                        side: BorderSide(
                          color: _selectedCategory == category
                              ? AppColors.logisticsNavy
                              : AppColors.softBorder,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Events List
              ..._events.map((event) {
                return _buildEventCard(context, event);
              }).toList(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 0),
    );
  }

  Widget _buildEventCard(BuildContext context, Map<String, String> event) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.eventDetail, arguments: event);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: BorderRadius.circular(AppRadii.card),
          border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
        ),
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 160,
              color: AppColors.paleSignalBlue,
              child: Image.network(
                event['image'] ?? '',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(
                      Icons.event,
                      size: 40,
                      color: AppColors.logisticsNavy,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event['title'] ?? '',
                    style: AppTextStyles.headline.copyWith(
                      color: AppColors.logisticsNavy,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Icon(
                        Icons.business,
                        size: 14,
                        color: AppColors.mutedOperationalInk,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        event['organization'] ?? '',
                        style: AppTextStyles.bodyMuted,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: AppColors.mutedOperationalInk,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(event['date'] ?? '', style: AppTextStyles.bodyMuted),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: AppColors.mutedOperationalInk,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        event['location'] ?? '',
                        style: AppTextStyles.bodyMuted,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
