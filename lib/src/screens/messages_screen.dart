import 'package:flutter/material.dart';
import '../theme.dart';

class MessagesScreen extends StatelessWidget {
  static const routeName = '/messages';
  const MessagesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: BraveColors.surface,
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: 12,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                return ListTile(
                  leading: CircleAvatar(backgroundColor: BraveColors.surface),
                  title: Text('Colleague $i', style: TextStyle(color: BraveColors.textPrimary)),
                  subtitle: Text('Last message preview...', style: TextStyle(color: BraveColors.textSecondary)),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('2:34 PM', style: TextStyle(color: BraveColors.textSecondary, fontSize: 12)),
                      const SizedBox(height: 6),
                      Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: BraveColors.primary, shape: BoxShape.circle), child: const Text('3')),
                    ],
                  ),
                  onTap: () {},
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
