import 'package:flutter/material.dart';

import '../constante/app_colors.dart';
import '../constante/app_fonts.dart';
import '../data/donnees_fictives.dart';
import '../models/colis.dart';
import '../models/notification_colis.dart';
import '../services/notification_store.dart';
import '../widgets/carte_colis.dart';
import '../widgets/champ_suivi.dart';
import '../widgets/colis_tile.dart';
import '../widgets/notification_tile.dart';
import '../widgets/notification_widget.dart';
import '../widgets/section_titre.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onVoirCarte;

  const HomeScreen({super.key, this.onVoirCarte});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Colis> _mesColis = colisFictifs;

  Colis? _colisSuivi;
  bool _chargement = false;

  @override
  void initState() {
    super.initState();
    // Par défaut, on affiche le premier colis non livré
    _colisSuivi = _mesColis.where((c) => !c.estLivre).firstOrNull;
    _controller.text = _colisSuivi?.numero ?? '';
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _rechercher() async {
    FocusScope.of(context).unfocus();
    final numero = _controller.text.trim().toUpperCase();

    if (numero.isEmpty) {
      _afficherMessage('Veuillez saisir un numéro de suivi.');
      return;
    }

    setState(() => _chargement = true);
    // Simule un appel réseau (Firebase plus tard)
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    final resultat = _mesColis.where((c) => c.numero == numero).firstOrNull;
    setState(() {
      _chargement = false;
      if (resultat != null) _colisSuivi = resultat;
    });

    if (resultat == null) {
      _afficherMessage('Aucun colis trouvé pour « $numero ».');
    }
  }

  void _selectionner(Colis colis) {
    setState(() {
      _colisSuivi = colis;
      _controller.text = colis.numero;
    });
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
    );
  }

  void _afficherMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.slate,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBanniere(),
          const SizedBox(height: 20),
          const SectionTitre(titre: 'Suivre un colis'),
          ChampSuivi(
            controller: _controller,
            onRechercher: _rechercher,
            chargement: _chargement,
          ),
          const SizedBox(height: 16),
          _colisSuivi != null
              ? CarteColis(colis: _colisSuivi!, onVoirCarte: widget.onVoirCarte)
              : _buildAucunColis(),
          const SizedBox(height: 24),
          _buildNotifications(),
          const SizedBox(height: 16),
          SectionTitre(titre: 'Mes colis (${_mesColis.length})'),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _mesColis.length,
            itemBuilder: (context, index) {
              final colis = _mesColis[index];
              return ColisTile(
                colis: colis,
                selectionne: colis.numero == _colisSuivi?.numero,
                onTap: () => _selectionner(colis),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBanniere() {
    final enCours = _mesColis.where((c) => !c.estLivre).length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.navyBlue, AppColors.royalBlue],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bonjour 👋',
                  style: TextStyle(
                    fontFamily: AppFonts.titre,
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Suivez vos colis en temps réel',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.8),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.skyBlue.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$enCours colis en cours',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.local_shipping_rounded,
            size: 64,
            color: AppColors.white.withValues(alpha: 0.9),
          ),
        ],
      ),
    );
  }

  Widget _buildAucunColis() {
    return Card(
      elevation: 0,
      color: AppColors.white,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.search_rounded, size: 40, color: AppColors.skyBlue),
            SizedBox(height: 8),
            Text(
              'Saisissez un numéro pour suivre votre colis',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotifications() {
    return ValueListenableBuilder<List<NotificationColis>>(
      valueListenable: NotificationStore.notifications,
      builder: (context, notifications, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitre(
              titre: 'Dernières notifications',
              action: 'Tout voir',
              onAction: () => afficherNotifications(context),
            ),
            Card(
              elevation: 0,
              color: AppColors.white,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: notifications.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Aucune notification'),
                      )
                    : Column(
                        children: [
                          for (final n in notifications.take(3))
                            NotificationTile(notification: n),
                        ],
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}
