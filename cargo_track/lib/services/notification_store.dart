import 'package:flutter/foundation.dart';

import '../data/donnees_fictives.dart';
import '../models/notification_colis.dart';

// Notifications partagées entre l'AppBar et l'écran d'accueil
class NotificationStore {
  static final ValueNotifier<List<NotificationColis>> notifications =
      ValueNotifier(_trier(notificationsFictives));

  static List<NotificationColis> _trier(List<NotificationColis> liste) =>
      List.of(liste)..sort((a, b) => b.date.compareTo(a.date));

  static int get nonLues => notifications.value.where((n) => !n.lu).length;

  static void ajouter(NotificationColis notification) {
    notifications.value = _trier([notification, ...notifications.value]);
  }

  static void toutMarquerCommeLu() {
    notifications.value =
        notifications.value.map((n) => n.copyWith(lu: true)).toList();
  }
}
