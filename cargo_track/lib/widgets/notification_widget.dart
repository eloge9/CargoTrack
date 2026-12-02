import 'package:flutter/material.dart';

import '../constante/app_colors.dart';
import '../constante/app_fonts.dart';
import '../models/notification_colis.dart';
import '../services/notification_store.dart';
import 'notification_tile.dart';

// Cloche de l'AppBar avec badge du nombre de notifications non lues
class NotificationWidget extends StatelessWidget {
  const NotificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<NotificationColis>>(
      valueListenable: NotificationStore.notifications,
      builder: (context, _, _) {
        final nonLues = NotificationStore.nonLues;
        return Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              onPressed: () => afficherNotifications(context),
              icon: const Icon(
                Icons.notifications_outlined,
                color: AppColors.slate,
              ),
              tooltip: 'Notifications',
            ),
            if (nonLues > 0)
              Positioned(
                top: 6,
                right: 6,
                // Le badge laisse passer le tap vers la cloche
                child: IgnorePointer(
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.danger,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$nonLues',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

// Feuille du bas listant toutes les notifications
Future<void> afficherNotifications(BuildContext context) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.iceWhite,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      final notifications = NotificationStore.notifications.value;
      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.7,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.grey.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Notifications',
                    style: TextStyle(
                      fontFamily: AppFonts.titre,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.slate,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Flexible(
                  child: notifications.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(24),
                          child: Text('Aucune notification'),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          itemCount: notifications.length,
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (_, i) =>
                              NotificationTile(notification: notifications[i]),
                        ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
  // Une fois la feuille fermée, tout est considéré comme lu
  NotificationStore.toutMarquerCommeLu();
}
