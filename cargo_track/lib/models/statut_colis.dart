import 'package:flutter/material.dart';

import '../constante/app_colors.dart';

enum StatutColis {
  enAttente('En attente', 'Attente', Icons.schedule_rounded, AppColors.grey),
  recupere('Récupéré', 'Récupéré', Icons.inventory_2_rounded, AppColors.skyBlue),
  enTransit('En transit', 'Transit', Icons.local_shipping_rounded, AppColors.royalBlue),
  enCoursLivraison('En cours de livraison', 'Livraison', Icons.delivery_dining_rounded, AppColors.warning),
  livre('Livré', 'Livré', Icons.check_circle_rounded, AppColors.success);

  final String libelle;
  final String libelleCourt;
  final IconData icone;
  final Color couleur;

  const StatutColis(this.libelle, this.libelleCourt, this.icone, this.couleur);
}
