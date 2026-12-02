import 'statut_colis.dart';

class EtapeLivraison {
  final StatutColis statut;
  final DateTime date;
  final String lieu;

  const EtapeLivraison({
    required this.statut,
    required this.date,
    required this.lieu,
  });
}

class Colis {
  final String numero;
  final String description;
  final String origine;
  final String destination;
  final StatutColis statut;
  final DateTime dateEstimee;
  final double poids;
  final List<EtapeLivraison> etapes;

  const Colis({
    required this.numero,
    required this.description,
    required this.origine,
    required this.destination,
    required this.statut,
    required this.dateEstimee,
    required this.poids,
    required this.etapes,
  });

  bool get estLivre => statut == StatutColis.livre;

  // Date à laquelle une étape a été atteinte (null si pas encore)
  DateTime? dateEtape(StatutColis s) {
    for (final etape in etapes) {
      if (etape.statut == s) return etape.date;
    }
    return null;
  }
}
