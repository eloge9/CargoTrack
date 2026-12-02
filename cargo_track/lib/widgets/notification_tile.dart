import 'package:flutter/material.dart';

import '../constante/app_colors.dart';
import '../models/notification_colis.dart';
import '../utils/formatage.dart';

// Une notification d'évolution de livraison
class NotificationTile extends StatelessWidget {
  final NotificationColis notification;

  const NotificationTile({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final statut = notification.statut;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: CircleAvatar(
        backgroundColor: statut.couleur.withValues(alpha: 0.12),
        child: Icon(statut.icone, color: statut.couleur, size: 20),
      ),
      title: Text(
        notification.titre,
        style: TextStyle(
          fontSize: 14,
          color: AppColors.slate,
          fontWeight: notification.lu ? FontWeight.w500 : FontWeight.w700,
        ),
      ),
      subtitle: Text(
        notification.message,
        style: const TextStyle(fontSize: 12, color: AppColors.grey),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            formaterIlYa(notification.date),
            style: const TextStyle(fontSize: 11, color: AppColors.grey),
          ),
          if (!notification.lu) ...[
            const SizedBox(height: 6),
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.royalBlue,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
