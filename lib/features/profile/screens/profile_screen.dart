import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../widgets/profile_header.dart';
import 'profile_edit_screen.dart';
import '../../settings/screens/settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ProfileHeader(
            initials: 'SR',
            name: 'Sara Rahman',
            subtitle: 'Université Mohammed V · Informatique · L3',
            roleBadge: 'Student',
            trustBadge: '🛡️ Trusted',
            trailing: TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
              child: Text('⚙️ Paramètres', style: GoogleFonts.inter(fontSize: 12, color: AppColors.white)),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 32,
                          child: ElevatedButton.icon(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileEditScreen())),
                            icon: const Icon(Icons.edit_outlined, size: 14),
                            label: Text('Modifier', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                              elevation: 0,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SizedBox(
                          height: 32,
                          child: OutlinedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Mes sessions (Member 2)')),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.text2,
                              side: const BorderSide(color: AppColors.border, width: 0.5),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                            ),
                            child: Text('Mes sessions', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _statGrid(),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border, width: 0.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('BIO', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.text3, letterSpacing: 0.07)),
                        const SizedBox(height: 8),
                        Text(
                          'Passionnée par les maths et l\'algorithmique. Toujours partante pour une bonne session d\'étude !',
                          style: GoogleFonts.inter(fontSize: 13, color: AppColors.text2, height: 1.6),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _bottomNav(context),
        ],
      ),
    );
  }

  Widget _statGrid() {
    final stats = [
      ('18', 'Sessions'),
      ('4.8★', 'Note'),
      ('12', 'Partenaires'),
      ('72', 'Trust'),
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 2.2,
      ),
      itemCount: 4,
      itemBuilder: (_, i) {
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border, width: 0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(stats[i].$1, style: AppTextStyles.statsNumber),
              const SizedBox(height: 2),
              Text(stats[i].$2, style: AppTextStyles.statLabel),
            ],
          ),
        );
      },
    );
  }

  Widget _bottomNav(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: BottomNavigationBar(
        currentIndex: 4,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.text3,
        selectedFontSize: 9,
        unselectedFontSize: 9,
        onTap: (i) {
          final screens = ['Discover', 'Map', 'Chat', 'Stats', 'Profile'];
          if (i != 4) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${screens[i]} (autre membre)')),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore_outlined, size: 22), label: 'Découvrir'),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined, size: 22), label: 'Carte'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_outlined, size: 22), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined, size: 22), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline, size: 22), label: 'Profil'),
        ],
      ),
    );
  }
}
