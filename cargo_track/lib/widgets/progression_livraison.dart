import 'package:flutter/material.dart';

import '../constante/app_colors.dart';
import '../models/colis.dart';
import '../models/statut_colis.dart';
import '../utils/formatage.dart';

// Les 5 étapes de livraison : cercles reliés par des traits
class ProgressionLivraison extends StatelessWidget {
  final Colis colis;

  const ProgressionLivraison({super.key, required this.colis});

  @override
  Widget build(BuildContext context) {
    const etapes = StatutColis.values;
    final actuelle = colis.statut.index;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < etapes.length; i++)
          Expanded(
            child: _Etape(
              statut: etapes[i],
              date: colis.dateEtape(etapes[i]),
              atteinte: i <= actuelle,
              estActuelle: i == actuelle,
              traitGaucheActif: i > 0 && i <= actuelle,
              traitDroitActif: i < actuelle,
              premiere: i == 0,
              derniere: i == etapes.length - 1,
            ),
          ),
      ],
    );
  }
}

class _Etape extends StatelessWidget {
  final StatutColis statut;
  final DateTime? date;
  final bool atteinte;
  final bool estActuelle;
  final bool traitGaucheActif;
  final bool traitDroitActif;
  final bool premiere;
  final bool derniere;

  const _Etape({
    required this.statut,
    required this.date,
    required this.atteinte,
    required this.estActuelle,
    required this.traitGaucheActif,
    required this.traitDroitActif,
    required this.premiere,
    required this.derniere,
  });

  Widget _trait(bool visible, bool actif) {
    return Expanded(
      child: Container(
        height: 3,
        color: !visible
            ? Colors.transparent
            : actif
                ? AppColors.royalBlue
                : AppColors.grey.withValues(alpha: 0.3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final taille = estActuelle ? 26.0 : 20.0;

    return Column(
      children: [
        SizedBox(
          height: 26,
          child: Row(
            children: [
              _trait(!premiere, traitGaucheActif),
              Container(
                width: taille,
                height: taille,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: atteinte ? AppColors.royalBlue : AppColors.white,
                  border: Border.all(
                    color: estActuelle
                        ? AppColors.skyBlue
                        : atteinte
                            ? AppColors.royalBlue
                            : AppColors.grey.withValues(alpha: 0.5),
                    width: estActuelle ? 4 : 2,
                  ),
                ),
                child: atteinte && !estActuelle
                    ? const Icon(Icons.check, size: 12, color: AppColors.white)
                    : null,
              ),
              _trait(!derniere, traitDroitActif),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          statut.libelleCourt,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 10,
            fontWeight: estActuelle ? FontWeight.w700 : FontWeight.w500,
            color: atteinte ? AppColors.slate : AppColors.grey,
          ),
        ),
        if (date != null)
          Text(
            formaterDateCourte(date!),
            style: const TextStyle(fontSize: 9, color: AppColors.grey),
          ),
      ],
    );
  }
}
