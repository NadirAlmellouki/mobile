import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';

class ProfileHeader extends StatelessWidget {
  final String initials;
  final String name;
  final String subtitle;
  final String? roleBadge;
  final String? trustBadge;
  final Widget? trailing;

  const ProfileHeader({
    super.key,
    required this.initials,
    required this.name,
    required this.subtitle,
    this.roleBadge,
    this.trustBadge,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4F46E5), Color(0xFF6366F1)],
        ),
      ),
      child: Stack(
        children: [
          if (trailing != null)
            Positioned(top: 0, right: 0, child: trailing!),
          Column(
            children: [
              const SizedBox(height: 8),
              Container(
                width: 72, height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.2),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 3),
                ),
                child: Center(
                  child: Text(initials, style: GoogleFonts.nunitoSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.white)),
                ),
              ),
              const SizedBox(height: 10),
              Text(name, style: GoogleFonts.nunitoSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.white)),
              const SizedBox(height: 2),
              Text(subtitle, style: GoogleFonts.inter(fontSize: 13, color: AppColors.white.withValues(alpha: 0.75))),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (roleBadge != null) ...[
                    _badge(roleBadge!, AppColors.primaryTint, const Color(0xFF3730A3)),
                    const SizedBox(width: 6),
                  ],
                  if (trustBadge != null)
                    _badge(trustBadge!, Colors.white.withValues(alpha: 0.2), AppColors.white),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _badge(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(100)),
      child: Text(text, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: fg)),
    );
  }
}
