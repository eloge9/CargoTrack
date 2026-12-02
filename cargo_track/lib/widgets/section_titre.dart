import 'package:flutter/material.dart';

import '../constante/app_colors.dart';
import '../constante/app_fonts.dart';

// Titre de section avec action optionnelle ("Tout voir")
class SectionTitre extends StatelessWidget {
  final String titre;
  final String? action;
  final VoidCallback? onAction;

  const SectionTitre({super.key, required this.titre, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              titre,
              style: const TextStyle(
                fontFamily: AppFonts.titre,
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.slate,
              ),
            ),
          ),
          if (action != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.royalBlue,
                visualDensity: VisualDensity.compact,
              ),
              child: Text(action!),
            ),
        ],
      ),
    );
  }
}
