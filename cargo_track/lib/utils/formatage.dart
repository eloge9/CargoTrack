const List<String> _mois = [
  'janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin',
  'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.',
];

String _deuxChiffres(int n) => n.toString().padLeft(2, '0');

// 4 déc. 2026
String formaterDate(DateTime d) => '${d.day} ${_mois[d.month - 1]} ${d.year}';

// 4 déc.
String formaterDateCourte(DateTime d) => '${d.day} ${_mois[d.month - 1]}';

// 14:30
String formaterHeure(DateTime d) =>
    '${_deuxChiffres(d.hour)}:${_deuxChiffres(d.minute)}';

// il y a 5 min, il y a 2 h...
String formaterIlYa(DateTime d) {
  final ecart = DateTime.now().difference(d);
  if (ecart.inMinutes < 1) return "à l'instant";
  if (ecart.inMinutes < 60) return 'il y a ${ecart.inMinutes} min';
  if (ecart.inHours < 24) return 'il y a ${ecart.inHours} h';
  return 'il y a ${ecart.inDays} j';
}
