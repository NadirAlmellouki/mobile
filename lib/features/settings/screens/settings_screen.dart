import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import 'blocked_users_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('← Retour', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text2)),
        ),
        title: const Text('Paramètres'),
      ),
      body: Column(
        children: [
          _settingsRow(
            context,
            label: 'Utilisateurs bloqués',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BlockedUsersScreen())),
          ),
          _settingsRow(
            context,
            label: 'Mes signalements',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Mes signalements (Member 4)')),
              );
            },
          ),
          _settingsRow(
            context,
            label: 'Se déconnecter',
            textColor: AppColors.error,
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text('Se déconnecter ?', style: GoogleFonts.nunitoSans(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text1)),
                  content: Text('Tu devras te reconnecter.', style: GoogleFonts.inter(fontSize: 13, color: AppColors.text2)),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text('Annuler', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text2)),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      child: Text('Se déconnecter', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.error)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _settingsRow(BuildContext context, {required String label, VoidCallback? onTap, Color? textColor}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
        ),
        child: Text(label, style: GoogleFonts.inter(fontSize: 13, color: textColor ?? AppColors.text1, fontWeight: FontWeight.w400)),
      ),
    );
  }
}
