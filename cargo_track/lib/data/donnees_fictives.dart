import '../models/colis.dart';
import '../models/notification_colis.dart';
import '../models/statut_colis.dart';

// Données de test, à remplacer plus tard par Hive et Firebase
final DateTime _maintenant = DateTime.now();

DateTime _ilYa({int jours = 0, int heures = 0}) =>
    _maintenant.subtract(Duration(days: jours, hours: heures));

final List<Colis> colisFictifs = [
  Colis(
    numero: 'CT123456789',
    description: 'Ordinateur portable',
    origine: 'Lomé',
    destination: 'Kara',
    statut: StatutColis.enTransit,
    dateEstimee: _maintenant.add(const Duration(days: 1)),
    poids: 2.4,
    etapes: [
      EtapeLivraison(statut: StatutColis.enAttente, date: _ilYa(jours: 2, heures: 5), lieu: 'Lomé'),
      EtapeLivraison(statut: StatutColis.recupere, date: _ilYa(jours: 1, heures: 20), lieu: 'Agence Lomé'),
      EtapeLivraison(statut: StatutColis.enTransit, date: _ilYa(heures: 6), lieu: 'Atakpamé'),
    ],
  ),
  Colis(
    numero: 'CT987654321',
    description: 'Vêtements',
    origine: 'Kpalimé',
    destination: 'Lomé',
    statut: StatutColis.enCoursLivraison,
    dateEstimee: _maintenant.add(const Duration(hours: 3)),
    poids: 1.1,
    etapes: [
      EtapeLivraison(statut: StatutColis.enAttente, date: _ilYa(jours: 1, heures: 8), lieu: 'Kpalimé'),
      EtapeLivraison(statut: StatutColis.recupere, date: _ilYa(jours: 1, heures: 2), lieu: 'Agence Kpalimé'),
      EtapeLivraison(statut: StatutColis.enTransit, date: _ilYa(heures: 14), lieu: 'Route N5'),
      EtapeLivraison(statut: StatutColis.enCoursLivraison, date: _ilYa(heures: 1), lieu: 'Lomé'),
    ],
  ),
  Colis(
    numero: 'CT555222111',
    description: 'Documents administratifs',
    origine: 'Sokodé',
    destination: 'Lomé',
    statut: StatutColis.enAttente,
    dateEstimee: _maintenant.add(const Duration(days: 3)),
    poids: 0.3,
    etapes: [
      EtapeLivraison(statut: StatutColis.enAttente, date: _ilYa(heures: 2), lieu: 'Sokodé'),
    ],
  ),
  Colis(
    numero: 'CT444888999',
    description: 'Téléphone',
    origine: 'Lomé',
    destination: 'Tsévié',
    statut: StatutColis.livre,
    dateEstimee: _ilYa(jours: 2),
    poids: 0.5,
    etapes: [
      EtapeLivraison(statut: StatutColis.enAttente, date: _ilYa(jours: 4), lieu: 'Lomé'),
      EtapeLivraison(statut: StatutColis.recupere, date: _ilYa(jours: 3, heures: 20), lieu: 'Agence Lomé'),
      EtapeLivraison(statut: StatutColis.enTransit, date: _ilYa(jours: 3, heures: 10), lieu: 'Route N1'),
      EtapeLivraison(statut: StatutColis.enCoursLivraison, date: _ilYa(jours: 2, heures: 4), lieu: 'Tsévié'),
      EtapeLivraison(statut: StatutColis.livre, date: _ilYa(jours: 2), lieu: 'Tsévié'),
    ],
  ),
];

final List<NotificationColis> notificationsFictives = [
  NotificationColis(
    titre: 'Colis en cours de livraison',
    message: 'Votre colis CT987654321 arrive dans environ 3 h.',
    date: _ilYa(heures: 1),
    numeroColis: 'CT987654321',
    statut: StatutColis.enCoursLivraison,
  ),
  NotificationColis(
    titre: 'Colis enregistré',
    message: 'Votre colis CT555222111 attend sa récupération.',
    date: _ilYa(heures: 2),
    numeroColis: 'CT555222111',
    statut: StatutColis.enAttente,
  ),
  NotificationColis(
    titre: 'Colis en transit',
    message: 'Votre colis CT123456789 est passé par Atakpamé.',
    date: _ilYa(heures: 6),
    numeroColis: 'CT123456789',
    statut: StatutColis.enTransit,
  ),
  NotificationColis(
    titre: 'Colis livré',
    message: 'Votre colis CT444888999 a été livré à Tsévié.',
    date: _ilYa(jours: 2),
    numeroColis: 'CT444888999',
    statut: StatutColis.livre,
    lu: true,
  ),
];
