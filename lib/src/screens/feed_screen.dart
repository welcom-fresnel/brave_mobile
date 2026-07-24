import 'package:flutter/material.dart';
import '../theme.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Text('Brave', style: TextStyle(color: BraveColors.primary, fontSize: 20, fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),
                const SizedBox(width: 6),
                CircleAvatar(radius: 16, backgroundColor: BraveColors.surface),
              ],
            ),
          ),
          // Stories row
          SizedBox(
            height: 90,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, i) => Column(
                children: [
                  CircleAvatar(radius: 28, backgroundColor: BraveColors.surface),
                  const SizedBox(height: 6),
                  Text('User $i', style: TextStyle(color: BraveColors.textSecondary, fontSize: 12)),
                ],
              ),
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemCount: 8,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: 6,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                return Card(
                  color: BraveColors.surface,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(backgroundColor: BraveColors.background),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Alex Martin', style: TextStyle(color: BraveColors.textPrimary, fontWeight: FontWeight.bold)),
                                Text('Engineer • Platform', style: TextStyle(color: BraveColors.textSecondary, fontSize: 12)),
                              ],
                            ),
                            const Spacer(),
                            IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz, color: BraveColors.textSecondary)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text('This is a sample post to show layout and styling.', style: TextStyle(color: BraveColors.textPrimary)),
                        const SizedBox(height: 8),
                        Container(height: 160, color: Colors.black26),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.thumb_up_off_alt, color: BraveColors.textSecondary),
                            const SizedBox(width: 8),
                            Icon(Icons.emoji_emotions_outlined, color: BraveColors.textSecondary),
                            const Spacer(),
                            Text('12 comments', style: TextStyle(color: BraveColors.textSecondary)),
                            const SizedBox(width: 8),
                            Icon(Icons.share, color: BraveColors.textSecondary),
                          ],
                        )
                      ],
                    ),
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
