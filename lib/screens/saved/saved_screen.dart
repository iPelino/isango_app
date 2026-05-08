import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  String _selectedFilter = 'All Saved';

  final List<String> _filterOptions = ['All Saved', 'RSVPs', 'Reminders'];

  // Sample saved events with detailed information
  final List<Map<String, dynamic>> _savedEvents = [
    {
      'title': 'Student Tech Expo',
      'date': 'Oct 12, 2023',
      'time': '10:00 AM - 4:00 PM',
      'location': 'Main Campus Center',
      'image':
          'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&h=300&fit=crop',
      'isLive': true,
      'reminderSet': true,
      'rsvpStatus': 'Confirmed', // Confirmed, Pending
    },
    {
      'title': 'Zen Wellness Session',
      'date': 'Oct 15, 2023',
      'time': '6:00 PM - 7:30 PM',
      'location': 'North Quad Lawn',
      'image':
          'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=400&h=300&fit=crop',
      'isLive': false,
      'reminderSet': false,
      'rsvpStatus': 'Pending',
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
          icon: const Icon(Icons.menu),
          color: AppColors.logisticsNavy,
          onPressed: () {
            // TODO: Open drawer menu
          },
        ),
        title: Text(
          'Saved Events',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          SizedBox(width: 48), // Balance for centering
        ],
      ),
      body: Column(
        children: [
          // Filter Chips
          Padding(
            padding: const EdgeInsets.all(AppSpacing.page),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ..._filterOptions.map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: FilterChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = filter;
                          });
                        },
                        labelStyle: AppTextStyles.label.copyWith(
                          color: isSelected
                              ? AppColors.nearBlackInk
                              : AppColors.mutedOperationalInk,
                          fontWeight: FontWeight.w600,
                        ),
                        backgroundColor: isSelected
                            ? AppColors.paleSignalBlue
                            : AppColors.cardWhite,
                        selectedColor: AppColors.paleSignalBlue,
                        side: BorderSide(
                          color: isSelected
                              ? Colors.transparent
                              : AppColors.softBorder,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ),

          // Empty State or Events List
          Expanded(
            child: _savedEvents.isEmpty
                ? _buildEmptyState()
                : _buildEventsList(),
          ),
        ],
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 1),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Bookmark Icon
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.softBorder,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.bookmark,
              color: AppColors.mutedOperationalInk,
              size: 32,
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Heading
          Text(
            'No saved events',
            style: AppTextStyles.title.copyWith(color: AppColors.nearBlackInk),
          ),
          const SizedBox(height: AppSpacing.xs),

          // Description
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
            child: Text(
              'Your saved list is empty. Explore upcoming events on campus to get started.',
              style: AppTextStyles.body.copyWith(
                color: AppColors.mutedOperationalInk,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Explore Events Button
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.home);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.logisticsNavy,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 4,
            ),
            child: Text(
              'Explore Events',
              style: AppTextStyles.label.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventsList() {
    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.page),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 0.95,
      ),
      itemCount: _savedEvents.length,
      itemBuilder: (context, index) {
        final event = _savedEvents[index];
        return _buildSavedEventCard(event);
      },
    );
  }

  Widget _buildSavedEventCard(Map<String, dynamic> event) {
    final isRsvpConfirmed = event['rsvpStatus'] == 'Confirmed';

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.eventDetail,
          arguments: {
            'title': event['title'],
            'date': event['date'],
            'time': event['time'],
            'location': event['location'],
          },
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: BorderRadius.circular(AppRadii.card),
          border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Image with overlays
            Stack(
              children: [
                // Image
                Container(
                  width: double.infinity,
                  height: 130,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(AppRadii.card),
                      topRight: Radius.circular(AppRadii.card),
                    ),
                    color: AppColors.softBorder,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(AppRadii.card),
                      topRight: Radius.circular(AppRadii.card),
                    ),
                    child: Image.network(
                      event['image'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.softBorder,
                          child: const Icon(Icons.image, size: 32),
                        );
                      },
                    ),
                  ),
                ),

                // Bookmark button (top right)
                Positioned(
                  top: AppSpacing.sm,
                  right: AppSpacing.sm,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite.withOpacity(0.95),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      Icons.bookmark,
                      color: AppColors.logisticsNavy,
                      size: 20,
                    ),
                  ),
                ),

                // "Live Now" badge (bottom left)
                if (event['isLive'] as bool)
                  Positioned(
                    bottom: AppSpacing.sm,
                    left: AppSpacing.sm,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.safetyOrange,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            'Live Now',
                            style: AppTextStyles.label.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),

            // Event Details
            Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    event['title'],
                    style: AppTextStyles.title.copyWith(
                      color: AppColors.nearBlackInk,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),

                  // Date, Time, Location
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: AppColors.mutedOperationalInk,
                        size: 14,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        event['date'],
                        style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Icon(
                        Icons.schedule,
                        color: AppColors.mutedOperationalInk,
                        size: 14,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        event['time'],
                        style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: AppColors.mutedOperationalInk,
                        size: 14,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          event['location'],
                          style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Bottom Action Bar
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.softBorder.withOpacity(0.3)),
                ),
              ),
              child: Row(
                children: [
                  // Reminder Button
                  if (event['reminderSet'] as bool)
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(AppRadii.lg),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.notifications_active,
                              color: AppColors.logisticsNavy,
                              size: 16,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              'Reminder Set',
                              style: AppTextStyles.label.copyWith(
                                color: AppColors.logisticsNavy,
                                fontWeight: FontWeight.w600,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          // TODO: Set reminder
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                            vertical: AppSpacing.xs,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_alarm,
                              color: AppColors.mutedOperationalInk,
                              size: 16,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              'Set Reminder',
                              style: AppTextStyles.label.copyWith(
                                color: AppColors.mutedOperationalInk,
                                fontWeight: FontWeight.w600,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(width: AppSpacing.sm),

                  // RSVP Status Button
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: isRsvpConfirmed
                          ? AppColors.paleSignalBlue
                          : AppColors.paleSignalBlue.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isRsvpConfirmed
                            ? AppColors.logisticsNavy.withOpacity(0.2)
                            : AppColors.softBorder,
                      ),
                    ),
                    child: Text(
                      'RSVP ${event['rsvpStatus']}',
                      style: AppTextStyles.label.copyWith(
                        color: isRsvpConfirmed
                            ? AppColors.logisticsNavy
                            : AppColors.mutedOperationalInk,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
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
