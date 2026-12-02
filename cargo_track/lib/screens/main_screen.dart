import 'package:cargo_track/screens/carte_itineraire_screen.dart';
import 'package:cargo_track/screens/historique_colis_screen.dart';
import 'package:cargo_track/screens/home_screen.dart';
import 'package:cargo_track/screens/profil_support_screen.dart';
import 'package:cargo_track/widgets/notification_widget.dart';
import 'package:flutter/material.dart';

import '../constante/app_colors.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int _currentIndex = 0;

  void setCurrentIndex(int index){
    setState(() {
      _currentIndex = index;
    });
  }

  late final List<Widget> _pages = [
    HomeScreen(onVoirCarte: () => setCurrentIndex(1)),
    const CarteItineraireScreen(),
    const HistoriqueColisScreen(),
    const ProfilSupportScreen()
  ];

  final List<String> _title = ["Cargo Track", "Carte & itinéraire", "Historique colis", "Profil & support "];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: Text(_title[_currentIndex]),
        backgroundColor: AppColors.background,
        scrolledUnderElevation: 0,
        actions: _currentIndex == 0
            ? const [NotificationWidget(), SizedBox(width: 8)]
            : null,
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.background,

        ),
        // IndexedStack garde l'état de chaque onglet (recherche, scroll...)
        child: IndexedStack(index: _currentIndex, children: _pages),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setCurrentIndex(index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.inactive,
        iconSize: 32,
        elevation: 10,
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Accueil'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.map),
              label: 'Carte & itinéraire'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'Historique'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profil & support'
          )
        ],
      ),
    );
  }
}
