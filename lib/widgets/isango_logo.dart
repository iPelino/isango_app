import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isango_app/core/theme/app_colors.dart';

class IsangoLogo extends StatelessWidget {
  const IsangoLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            color: AppColors.logisticsNavy,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.logisticsNavy.withValues(alpha: 0.28),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.location_on_rounded, color: Colors.white, size: 48),
              Positioned(
                top: 12,
                child: Text(
                  'Is',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    color: AppColors.logisticsNavy,
                    height: 1,
                  ),
                ),
              ),
              const Positioned(
                bottom: 10,
                child: Icon(Icons.menu_book_rounded, color: Colors.white54, size: 14),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'ISANGO',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.logisticsNavy,
            letterSpacing: 3,
          ),
        ),
        Text(
          'CAMPUS EVENTS',
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.mutedOperationalInk,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}
