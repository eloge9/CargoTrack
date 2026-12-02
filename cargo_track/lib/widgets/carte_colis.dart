import 'package:flutter/material.dart';

import '../constante/app_colors.dart';
import '../constante/app_fonts.dart';
import '../models/colis.dart';
import '../utils/formatage.dart';
import 'progression_livraison.dart';
import 'statut_chip.dart';

// Carte détaillée du colis suivi
class CarteColis extends StatelessWidget {
  final Colis colis;
  final VoidCallback? onVoirCarte;

  const CarteColis({super.key, required this.colis, this.onVoirCarte});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.white,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEntete(),
            const SizedBox(height: 16),
            _buildTrajet(),
            const SizedBox(height: 20),
            ProgressionLivraison(colis: colis),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 4),
            _buildPied(),
          ],
        ),
      ),
    );
  }

  Widget _buildEntete() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.skyBlue.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.inventory_2_rounded, color: AppColors.royalBlue),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                colis.numero,
                style: const TextStyle(
                  fontFamily: AppFonts.titre,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.slate,
                ),
              ),
              Text(
                '${colis.description} · ${colis.poids} kg',
                style: const TextStyle(fontSize: 13, color: AppColors.grey),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        StatutChip(statut: colis.statut, compact: true),
      ],
    );
  }

  Widget _buildTrajet() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.iceWhite,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: _Lieu(
              icone: Icons.trip_origin_rounded,
              titre: 'Départ',
              ville: colis.origine,
            ),
          ),
          const Icon(Icons.arrow_forward_rounded, color: AppColors.royalBlue),
          const SizedBox(width: 8),
          Expanded(
            child: _Lieu(
              icone: Icons.location_on_rounded,
              titre: 'Arrivée',
              ville: colis.destination,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPied() {
    final libelleDate = colis.estLivre
        ? 'Livré le ${formaterDate(colis.dateEstimee)}'
        : 'Estimée : ${formaterDate(colis.dateEstimee)}';

    return Row(
      children: [
        const Icon(Icons.event_rounded, size: 18, color: AppColors.grey),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            libelleDate,
            style: const TextStyle(fontSize: 13, color: AppColors.slate),
          ),
        ),
        if (!colis.estLivre)
          TextButton.icon(
            onPressed: onVoirCarte,
            icon: const Icon(Icons.map_outlined, size: 18),
            label: const Text('Carte'),
            style: TextButton.styleFrom(foregroundColor: AppColors.royalBlue),
          ),
      ],
    );
  }
}

class _Lieu extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String ville;

  const _Lieu({required this.icone, required this.titre, required this.ville});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icone, size: 18, color: AppColors.royalBlue),
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titre, style: const TextStyle(fontSize: 11, color: AppColors.grey)),
              Text(
                ville,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.slate,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
