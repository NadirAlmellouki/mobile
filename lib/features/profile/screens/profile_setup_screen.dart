import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Configuration du profil', style: AppTextStyles.appBarTitle),
            Text('Étape 1 / 4', style: GoogleFonts.inter(fontSize: 11, color: AppColors.text3)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profil ignoré')),
              );
            },
            child: Text('Ignorer', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text2)),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            color: AppColors.white,
            child: Container(
              height: 4,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(100), color: AppColors.surface),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 0.25,
                child: Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(100), color: AppColors.primary),
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        Container(
                          width: 80, height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryTint,
                            border: Border.all(color: const Color(0xFFC7D2FE), width: 3, style: BorderStyle.solid),
                          ),
                          child: const Center(child: Text('+', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.primary))),
                        ),
                        const SizedBox(height: 10),
                        Text('Ajouter une photo de profil', style: GoogleFonts.inter(fontSize: 12, color: AppColors.text3)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _inputGroup(context, 'Université', 'Université Mohammed V'),
                  const SizedBox(height: 12),
                  _inputGroup(context, 'Filière / Programme', 'Informatique'),
                  const SizedBox(height: 12),
                  _dropdownGroup(context, 'Année d\'études', 'L3', ['L1', 'L2', 'L3', 'M1', 'M2']),
                  const SizedBox(height: 12),
                  _textareaGroup(context, 'Bio', 'Passionné par les maths...'),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity, height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Profil configuré')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                        elevation: 0,
                      ),
                      child: Text('Continuer →', style: AppTextStyles.buttonLabel),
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

  Widget _inputGroup(BuildContext context, String label, String hint) {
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

  Widget _dropdownGroup(BuildContext context, String label, String value, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(label, style: AppTextStyles.inputLabel),
        ),
        SizedBox(
          height: 44,
          child: DropdownButtonFormField<String>(
            initialValue: value,
            style: AppTextStyles.inputValue,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border, width: 0.5)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border, width: 0.5)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary, width: 1)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              filled: true,
              fillColor: AppColors.white,
            ),
            items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (_) {},
          ),
        ),
      ],
    );
  }

  Widget _textareaGroup(BuildContext context, String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(label, style: AppTextStyles.inputLabel),
        ),
        TextField(
          maxLines: 3,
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
      ],
    );
  }
}
