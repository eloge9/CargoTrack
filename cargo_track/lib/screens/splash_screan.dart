import 'package:cargo_track/screens/main_screen.dart';
import 'package:flutter/material.dart';

import '../constante/app_colors.dart';
import '../constante/app_fonts.dart';

class SplashScrean extends StatefulWidget {
  const SplashScrean({super.key});

  @override
  State<SplashScrean> createState() => _SplashScreanState();
}

class _SplashScreanState extends State<SplashScrean>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoFade;
  late final Animation<double> _illustrationScale;
  late final Animation<Offset> _bottomSlide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );
    _illustrationScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.2, 0.8, curve: Curves.easeOutBack),
    );
    _bottomSlide = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.5, 1.0, curve: Curves.easeOutCubic),
    ));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _commencer() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.navyBlue, AppColors.royalBlue],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const SizedBox(height: 32),
              FadeTransition(opacity: _logoFade, child: _buildLogo()),
              Expanded(
                child: Center(
                  child: ScaleTransition(
                    scale: _illustrationScale,
                    child: _buildIllustration(),
                  ),
                ),
              ),
              SlideTransition(
                position: _bottomSlide,
                child: _buildBottomPanel(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.skyBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_shipping_rounded,
                color: AppColors.navyBlue,
                size: 28,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'CargoTrack',
              style: TextStyle(
                fontFamily: AppFonts.titre,
                color: AppColors.iceWhite,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Rapide. Sûr. En temps réel.',
          style: TextStyle(color: AppColors.skyBlue, fontSize: 15),
        ),
      ],
    );
  }

  Widget _buildIllustration() {
    return SizedBox(
      width: 260,
      height: 260,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _cercle(260, 0.08),
          _cercle(200, 0.12),
          _cercle(140, 0.18),
          Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              color: AppColors.iceWhite,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.navyBlue.withValues(alpha: 0.4),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.inventory_2_rounded,
              size: 56,
              color: AppColors.royalBlue,
            ),
          ),
          const Positioned(
            top: 18,
            right: 40,
            child: _Pastille(icon: Icons.location_on_rounded),
          ),
          const Positioned(
            bottom: 24,
            left: 30,
            child: _Pastille(icon: Icons.local_shipping_rounded),
          ),
          const Positioned(
            bottom: 50,
            right: 14,
            child: _Pastille(icon: Icons.notifications_active_rounded),
          ),
        ],
      ),
    );
  }

  Widget _cercle(double taille, double opacite) {
    return Container(
      width: taille,
      height: taille,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.skyBlue.withValues(alpha: opacite),
      ),
    );
  }

  Widget _buildBottomPanel() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 36),
      decoration: const BoxDecoration(
        color: AppColors.iceWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Vos colis,\nnotre priorité',
            style: TextStyle(
              fontFamily: AppFonts.titre,
              color: AppColors.slate,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Suivez vos colis en temps réel, de l\'expédition jusqu\'à '
            'la livraison, où que vous soyez.',
            style: TextStyle(
              color: AppColors.slate.withValues(alpha: 0.7),
              fontSize: 15,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: _commencer,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.royalBlue,
                foregroundColor: AppColors.iceWhite,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Commencer',
                style: TextStyle(
                  fontFamily: AppFonts.titre,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pastille extends StatelessWidget {
  final IconData icon;

  const _Pastille({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.navyBlue,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.skyBlue, width: 2),
      ),
      child: Icon(icon, color: AppColors.iceWhite, size: 20),
    );
  }
}
