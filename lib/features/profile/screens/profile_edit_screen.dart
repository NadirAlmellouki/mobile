import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class ProfileEditScreen extends StatelessWidget {
  const ProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Annuler', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text2)),
        ),
        title: Text('Modifier', style: AppTextStyles.appBarTitle),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profil sauvegardé')),
              );
              Navigator.pop(context);
            },
            child: Text('Sauvegarder', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: _inputGroup(context, 'Prénom', 'Sara')),
                const SizedBox(width: 8),
                Expanded(child: _inputGroup(context, 'Nom', 'Rahman')),
              ],
            ),
            const SizedBox(height: 12),
            _inputGroup(context, 'Université', 'Université Mohammed V'),
            const SizedBox(height: 12),
            _inputGroup(context, 'Filière', 'Informatique'),
            const SizedBox(height: 12),
            _textareaGroup(context, 'Bio', 'Passionnée par les maths…'),
          ],
        ),
      ),
    );
  }

  Widget _inputGroup(BuildContext context, String label, String value) {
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
            controller: TextEditingController(text: value),
            style: AppTextStyles.inputValue,
            decoration: InputDecoration(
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

  Widget _textareaGroup(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(label, style: AppTextStyles.inputLabel),
        ),
        TextField(
          controller: TextEditingController(text: value),
          maxLines: 3,
          style: AppTextStyles.inputValue,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border, width: 0.5)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border, width: 0.5)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary, width: 1)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            filled: true,
            fillColor: AppColors.white,
          ),
        ),
      ],
    );
  }
}
