import 'package:flutter/material.dart';
import '../theme.dart';

class ChatScreen extends StatelessWidget {
  static const routeName = '/chat';
  const ChatScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: Column(
        children: [
          Expanded(child: ListView.builder(itemCount: 10, itemBuilder: (_, i) => Align(alignment: i % 2 == 0 ? Alignment.centerRight : Alignment.centerLeft, child: Container(margin: const EdgeInsets.all(8), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: i % 2 == 0 ? BraveColors.primary : BraveColors.surface, borderRadius: BorderRadius.circular(12)), child: Text('Message $i'))))),
          SafeArea(child: Padding(padding: const EdgeInsets.all(8.0), child: Row(children: [Expanded(child: TextField()), IconButton(onPressed: () {}, icon: const Icon(Icons.send))])))
        ],
      ),
    );
  }
}
