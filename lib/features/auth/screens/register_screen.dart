import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../widgets/auth_card.dart';
import '../../profile/screens/profile_setup_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    side: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
                    foregroundColor: AppColors.white,
                  ),
                  child: Text('← Retour', style: GoogleFonts.inter(fontSize: 12)),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text('Inscription', style: GoogleFonts.nunitoSans(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.white)),
                ),
                const SizedBox(height: 4),
                Center(
                  child: Text('Créer un compte',
                    style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.6)),
                  ),
                ),
                const SizedBox(height: 24),
                AuthCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: _inputGroup(context, 'Prénom', 'Sara')),
                          const SizedBox(width: 8),
                          Expanded(child: _inputGroup(context, 'Nom', 'Rahman')),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _inputGroup(context, 'Email universitaire', 'sara@univ.ma'),
                      const SizedBox(height: 12),
                      _inputGroup(context, 'Mot de passe', '8+ caractères', obscure: true),
                      const SizedBox(height: 12),
                      _inputGroup(context, 'Confirmer le mot de passe', '••••••••', obscure: true),
                      const SizedBox(height: 14),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: SizedBox(width: 16, height: 16, child: Checkbox(value: false, onChanged: null)),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'J\'accepte les conditions d\'utilisation et la politique de confidentialité',
                              style: GoogleFonts.inter(fontSize: 12, color: AppColors.text2),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity, height: 48,
                        child: ElevatedButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileSetupScreen())),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                            elevation: 0,
                          ),
                          child: Text('Créer mon compte', style: AppTextStyles.buttonLabel),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Déjà membre ?', style: GoogleFonts.inter(fontSize: 13, color: AppColors.text2)),
                            const SizedBox(width: 4),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Se connecter', style: AppTextStyles.linkText),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputGroup(BuildContext context, String label, String hint, {bool obscure = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(label, style: AppTextStyles.inputLabel),
        ),
        SizedBox(
          height: 44,
          child: TextField(
            obscureText: obscure,
            style: AppTextStyles.inputValue,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.inter(fontSize: 14, color: AppColors.text3),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border, width: 0.5)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border, width: 0.5)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary, width: 1)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              filled: true,
              fillColor: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}
