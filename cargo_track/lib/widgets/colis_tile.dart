import 'package:flutter/material.dart';

import '../constante/app_colors.dart';
import '../models/colis.dart';
import 'statut_chip.dart';

// Ligne compacte d'un colis dans une liste
class ColisTile extends StatelessWidget {
  final Colis colis;
  final bool selectionne;
  final VoidCallback? onTap;

  const ColisTile({
    super.key,
    required this.colis,
    this.selectionne = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: selectionne
            ? const BorderSide(color: AppColors.royalBlue, width: 1.5)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: colis.statut.couleur.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(colis.statut.icone, color: colis.statut.couleur),
        ),
        title: Text(
          colis.numero,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.slate,
          ),
        ),
        subtitle: Text(
          '${colis.origine} → ${colis.destination}',
          style: const TextStyle(fontSize: 12, color: AppColors.grey),
        ),
        trailing: StatutChip(statut: colis.statut, compact: true),
      ),
    );
  }
}
