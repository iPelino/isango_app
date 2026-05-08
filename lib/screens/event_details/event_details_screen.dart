import 'package:flutter/material.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';

class EventDetailsScreen extends StatefulWidget {
  final Map<String, String>? event;

  const EventDetailsScreen({super.key, this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  bool _isBookmarked = false;
  bool _isReminded = false;

  final Map<String, String> _defaultEvent = {
    'title': 'Annual Career Fair 2024',
    'subtitle': 'Connecting students with industry leaders',
    'date': 'Fri, Nov 15',
    'time': '10:00 AM - 4:00 PM',
    'location': 'Grand Ballroom, Student Union',
    'locationArea': 'Main Campus',
    'category': 'Academic',
    'organizer': 'Student Career Center',
    'email': 'career-center@university.edu',
    'host': 'University Services',
    'format': 'In-person / Hybrid options available',
    'description':
        'Join us for the biggest career event of the year! Over 100 companies will be on campus to meet with students from all faculties. Bring your CV and prepare for on-the-spot interviews.',
  };

  final List<Map<String, String>> _agenda = [
    {'time': '10:00 AM', 'event': 'Doors Open & Registration'},
    {'time': '10:30 AM', 'event': 'Keynote Address: Future of Work'},
    {'time': '11:00 AM', 'event': 'Networking Sessions Begin'},
    {'time': '4:00 PM', 'event': 'Event Concludes'},
  ];

  @override
  Widget build(BuildContext context) {
    final event = widget.event ?? _defaultEvent;

    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: AppColors.logisticsNavy,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Event Details',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.paleSignalBlue.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                _isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
                color: AppColors.logisticsNavy,
              ),
              onPressed: () {
                setState(() => _isBookmarked = !_isBookmarked);
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.page),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero Card
                  _buildHeroCard(event),
                  const SizedBox(height: AppSpacing.lg),

                  // Organizer & Venue Grid
                  Row(
                    children: [
                      Expanded(child: _buildOrganizerCard(event)),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: _buildVenueCard(event)),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Description Section
                  _buildDescriptionSection(event),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActionBar(),
    );
  }

  Widget _buildHeroCard(Map<String, String> event) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: AppColors.softBorder),
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Location and Category badges
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.paleSignalBlue,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.paleSignalBlue.withOpacity(0.5),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 14,
                      color: Color(0xFF264191),
                    ),
                    const SizedBox(width: AppSpacing.xxs),
                    Text(
                      event['locationArea'] ?? 'Main Campus',
                      style: AppTextStyles.label.copyWith(
                        color: const Color(0xFF264191),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.paleSignalBlue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.paleSignalBlue.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.school,
                      size: 14,
                      color: Color(0xFF4059AA),
                    ),
                    const SizedBox(width: AppSpacing.xxs),
                    Text(
                      event['category'] ?? 'Academic',
                      style: AppTextStyles.label.copyWith(
                        color: const Color(0xFF4059AA),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Title and Subtitle
          Text(
            event['title'] ?? 'Event Title',
            style: AppTextStyles.display.copyWith(
              color: AppColors.logisticsNavy,
              fontSize: 28,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            event['subtitle'] ?? 'Event subtitle',
            style: AppTextStyles.body.copyWith(
              color: AppColors.mutedOperationalInk,
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Date and Time
          Container(
            padding: const EdgeInsets.only(top: AppSpacing.md),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.softBorder.withOpacity(0.3)),
              ),
            ),
            child: Row(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      color: Color(0xFF001142),
                      size: 16,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      event['date'] ?? 'Date TBA',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.logisticsNavy,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: AppSpacing.md),
                SizedBox(
                  height: 16,
                  child: VerticalDivider(color: AppColors.softBorder),
                ),
                const SizedBox(width: AppSpacing.md),
                Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      color: Color(0xFF001142),
                      size: 16,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      event['time'] ?? 'Time TBA',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.logisticsNavy,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrganizerCard(Map<String, String> event) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.5)),
      ),
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.paleSignalBlue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.group, color: Colors.white, size: 18),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  event['organizer'] ?? 'Organizer',
                  style: AppTextStyles.title.copyWith(fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),

          // Email
          Row(
            children: [
              const Icon(
                Icons.mail_outline,
                size: 16,
                color: Color(0xFF444651),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  event['email'] ?? 'email@university.edu',
                  style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),

          // Host
          Row(
            children: [
              const Icon(Icons.person, size: 16, color: Color(0xFF444651)),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  event['host'] ?? 'Host info',
                  style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),

          // Reminder
          Container(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.softBorder.withOpacity(0.2)),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.notifications,
                  size: 16,
                  color: Color(0xFF4059AA),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    'Remind: 30 mins before',
                    style: AppTextStyles.label.copyWith(
                      color: const Color(0xFF4059AA),
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVenueCard(Map<String, String> event) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.5)),
      ),
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.safetyOrange.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.apartment,
                  color: Color(0xFFFD761A),
                  size: 18,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  event['location'] ?? 'Venue',
                  style: AppTextStyles.title.copyWith(fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),

          // Format
          Row(
            children: [
              const Icon(Icons.videocam, size: 16, color: Color(0xFF444651)),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  event['format'] ?? 'In-person',
                  style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(Map<String, String> event) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.softBorder.withOpacity(0.3)),
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.softBorder.withOpacity(0.2),
                ),
              ),
            ),
            child: Text(
              'About the Event',
              style: AppTextStyles.headline.copyWith(
                color: AppColors.logisticsNavy,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Description
          Text(
            event['description'] ?? 'Event description',
            style: AppTextStyles.body.copyWith(height: 1.5),
          ),
          const SizedBox(height: AppSpacing.md),

          // Agenda
          Container(
            decoration: BoxDecoration(
              color: Color(0xFFF4F3FA),
              borderRadius: BorderRadius.circular(AppRadii.lg),
              border: Border.all(color: AppColors.softBorder.withOpacity(0.2)),
            ),
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.view_agenda,
                      size: 16,
                      color: Color(0xFF4059AA),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      'Agenda Summary',
                      style: AppTextStyles.title.copyWith(
                        fontSize: 14,
                        color: AppColors.nearBlackInk,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                ..._agenda.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 70,
                          child: Text(
                            item['time'] ?? '',
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.logisticsNavy,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            item['event'] ?? '',
                            style: AppTextStyles.bodyMuted,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActionBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite.withOpacity(0.95),
        border: Border(
          top: BorderSide(color: AppColors.softBorder.withOpacity(0.3)),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.md,
        AppSpacing.page,
        AppSpacing.md + MediaQuery.of(context).padding.bottom,
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                setState(() => _isReminded = !_isReminded);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _isReminded
                          ? 'Reminder set for 30 mins before'
                          : 'Reminder removed',
                    ),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF001142), width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.notifications_active, size: 16),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    'Set Reminder',
                    style: AppTextStyles.title.copyWith(
                      color: AppColors.logisticsNavy,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('RSVP submitted!')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.safetyOrange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                elevation: 4,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.event_available, size: 16),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    'RSVP',
                    style: AppTextStyles.title.copyWith(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
