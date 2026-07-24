import 'package:flutter/material.dart';
import '../theme.dart';

class NotificationsScreen extends StatelessWidget {
  static const routeName = '/notifications';
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                const Text('Notifications', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const Spacer(),
                TextButton(onPressed: () {}, child: Text('Mark all read', style: TextStyle(color: BraveColors.primary)))
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: 10,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final unread = i % 3 == 0;
                return Container(
                  decoration: BoxDecoration(color: unread ? BraveColors.surface.withOpacity(0.95) : BraveColors.surface, borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      CircleAvatar(backgroundColor: BraveColors.background),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(unread ? 'New comment on your post' : 'Company announcement', style: TextStyle(color: BraveColors.textPrimary)),
                        const SizedBox(height: 4),
                        Text('2h ago', style: TextStyle(color: BraveColors.textSecondary, fontSize: 12))
                      ])),
                      if (unread) Container(width: 8, height: 8, decoration: BoxDecoration(color: BraveColors.primary, shape: BoxShape.circle))
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
