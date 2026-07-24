import 'package:flutter/material.dart';
import '../theme.dart';

class ColleaguesScreen extends StatelessWidget {
  static const routeName = '/colleagues';
  const ColleaguesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(padding: const EdgeInsets.all(12), child: TextField(decoration: InputDecoration(filled: true, fillColor: BraveColors.surface, hintText: 'Search colleagues', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none)))),
          Expanded(child: ListView.separated(itemCount: 30, separatorBuilder: (_, __) => const Divider(), itemBuilder: (context, i) => ListTile(leading: CircleAvatar(backgroundColor: BraveColors.surface), title: Text('Employee $i', style: TextStyle(color: BraveColors.textPrimary)), subtitle: Text('Role • Dept', style: TextStyle(color: BraveColors.textSecondary)), trailing: TextButton(onPressed: () {}, child: const Text('Message'))))),
        ],
      ),
    );
  }
}
