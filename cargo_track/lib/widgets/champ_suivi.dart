import 'package:flutter/material.dart';

import '../constante/app_colors.dart';

// Champ de saisie du numéro de suivi + bouton de recherche
class ChampSuivi extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onRechercher;
  final bool chargement;

  const ChampSuivi({
    super.key,
    required this.controller,
    required this.onRechercher,
    this.chargement = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => onRechercher(),
            decoration: InputDecoration(
              hintText: 'Ex : CT123456789',
              hintStyle: const TextStyle(color: AppColors.grey),
              prefixIcon: const Icon(Icons.qr_code_rounded, color: AppColors.royalBlue),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.royalBlue, width: 1.5),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 56,
          height: 56,
          child: ElevatedButton(
            onPressed: chargement ? null : onRechercher,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.royalBlue,
              foregroundColor: AppColors.white,
              disabledBackgroundColor: AppColors.royalBlue.withValues(alpha: 0.6),
              padding: EdgeInsets.zero,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: chargement
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: AppColors.white,
                    ),
                  )
                : const Icon(Icons.search_rounded, size: 26),
          ),
        ),
      ],
    );
  }
}
