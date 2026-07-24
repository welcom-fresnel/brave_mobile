import 'package:flutter/material.dart';
import '../theme.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/profile';
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Container(
            height: 160,
            decoration: BoxDecoration(gradient: LinearGradient(colors: [BraveColors.surface, BraveColors.background])),
            child: Center(child: CircleAvatar(radius: 44, backgroundColor: BraveColors.background)),
          ),
          const SizedBox(height: 12),
          Text('Alex Martin', style: TextStyle(color: BraveColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Row(children: [
            Container(padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8), decoration: BoxDecoration(color: BraveColors.surface, borderRadius: BorderRadius.circular(12)), child: Text('Engineer', style: TextStyle(color: BraveColors.textSecondary))),
            const SizedBox(width: 8),
            Text('Platform • Joined Jan 2024', style: TextStyle(color: BraveColors.textSecondary)),
          ]),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            Column(children: [Text('24', style: TextStyle(color: BraveColors.textPrimary, fontWeight: FontWeight.bold)), Text('Posts', style: TextStyle(color: BraveColors.textSecondary))]),
            Column(children: [Text('180', style: TextStyle(color: BraveColors.textPrimary, fontWeight: FontWeight.bold)), Text('Colleagues', style: TextStyle(color: BraveColors.textSecondary))]),
            Column(children: [Text('Jan 2022', style: TextStyle(color: BraveColors.textPrimary, fontWeight: FontWeight.bold)), Text('Joined', style: TextStyle(color: BraveColors.textSecondary))]),
          ]),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: BraveColors.primary), child: const Text('Edit profile')),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          Text('My posts', style: TextStyle(color: BraveColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          // sample posts
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 8, crossAxisSpacing: 8),
            itemCount: 6,
            itemBuilder: (context, i) => Container(color: BraveColors.surface, height: 120),
          ),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: BraveColors.error), child: const Text('Logout'))
        ],
      ),
    );
  }
}
