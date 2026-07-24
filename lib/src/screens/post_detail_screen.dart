import 'package:flutter/material.dart';
import '../theme.dart';

class PostDetailScreen extends StatelessWidget {
  static const routeName = '/post-detail';
  const PostDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post')),
      body: Column(
        children: [
          Expanded(child: Center(child: Text('Full post content here', style: TextStyle(color: BraveColors.textPrimary)))),
          SafeArea(child: Padding(padding: const EdgeInsets.all(8.0), child: Row(children: [
            Expanded(child: TextField(decoration: const InputDecoration(hintText: 'Add a comment'))),
            IconButton(onPressed: () {}, icon: const Icon(Icons.send))
          ])))
        ],
      ),
    );
  }
}
