import 'package:flutter/material.dart';

import '../models/statut_colis.dart';

class StatutChip extends StatelessWidget {
  final StatutColis statut;
  final bool compact;

  const StatutChip({super.key, required this.statut, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(statut.icone, size: 16, color: statut.couleur),
      label: Text(compact ? statut.libelleCourt : statut.libelle),
      labelStyle: TextStyle(
        color: statut.couleur,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      backgroundColor: statut.couleur.withValues(alpha: 0.12),
      side: BorderSide.none,
      shape: const StadiumBorder(),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}
