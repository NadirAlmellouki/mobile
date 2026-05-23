import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4F46E5), Color(0xFF1E1B4B)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const Spacer(flex: 2),
                Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                  child: Icon(Icons.person, color: Colors.white.withValues(alpha: 0.8), size: 44),
                ),
                const SizedBox(height: 20),
                Text('StudySync', style: GoogleFonts.nunitoSans(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.white)),
                const SizedBox(height: 8),
                Text(
                  'Trouve des partenaires d\'étude\nprès de toi, en temps réel.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(fontSize: 15, color: Colors.white.withValues(alpha: 0.75), height: 1.6),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _dot(28, AppColors.white),
                    const SizedBox(width: 8),
                    _dot(8, Colors.white.withValues(alpha: 0.3)),
                    const SizedBox(width: 8),
                    _dot(8, Colors.white.withValues(alpha: 0.3)),
                  ],
                ),
                const SizedBox(height: 40),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white.withValues(alpha: 0.12),
                  ),
                  child: Column(
                    children: [
                      const Text('📚', style: TextStyle(fontSize: 36)),
                      const SizedBox(height: 8),
                      Text('Trouve tes partenaires', style: GoogleFonts.nunitoSans(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.white)),
                      const SizedBox(height: 6),
                      Text('Même matière, même endroit, même moment.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.6), height: 1.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity, height: 48,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                      elevation: 0,
                    ),
                    child: Text('Commencer →', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                  child: Text('J\'ai déjà un compte',
                    style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.6)),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dot(double width, Color color) {
    return Container(
      width: width, height: 6,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(3), color: color),
    );
  }
}
