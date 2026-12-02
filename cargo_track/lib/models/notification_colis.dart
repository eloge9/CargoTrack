import 'statut_colis.dart';

class NotificationColis {
  final String titre;
  final String message;
  final DateTime date;
  final String numeroColis;
  final StatutColis statut;
  final bool lu;

  const NotificationColis({
    required this.titre,
    required this.message,
    required this.date,
    required this.numeroColis,
    required this.statut,
    this.lu = false,
  });

  NotificationColis copyWith({bool? lu}) {
    return NotificationColis(
      titre: titre,
      message: message,
      date: date,
      numeroColis: numeroColis,
      statut: statut,
      lu: lu ?? this.lu,
    );
  }
}
