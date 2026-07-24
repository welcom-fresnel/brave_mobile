import 'package:flutter/material.dart';
import '../theme.dart';

class CallsScreen extends StatelessWidget {
  static const routeName = '/calls';
  const CallsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: 12,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          return Card(
            color: BraveColors.surface,
            child: ListTile(
              leading: CircleAvatar(backgroundColor: BraveColors.background),
              title: Text('Contact $i', style: TextStyle(color: BraveColors.textPrimary)),
              subtitle: Text('Department', style: TextStyle(color: BraveColors.textSecondary)),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                TextButton(onPressed: () => _showCallSim(context, 'Audio Call $i'), child: const Text('Call')),
                const SizedBox(width: 6),
                ElevatedButton(onPressed: () => _showCallSim(context, 'Video Call $i'), child: const Text('Video')),
              ]),
            ),
          );
        },
      ),
    );
  }

  void _showCallSim(BuildContext context, String title) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => CallSimPage(title: title)));
  }
}

class CallSimPage extends StatefulWidget {
  final String title;
  const CallSimPage({Key? key, required this.title}) : super(key: key);

  @override
  State<CallSimPage> createState() => _CallSimPageState();
}

class _CallSimPageState extends State<CallSimPage> {
  late final Stopwatch _sw;
  Duration _elapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    _sw = Stopwatch()..start();
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() => _elapsed = _sw.elapsed);
      return _sw.isRunning;
    });
  }

  @override
  void dispose() {
    _sw.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = _elapsed.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = _elapsed.inSeconds.remainder(60).toString().padLeft(2, '0');
    return Scaffold(
      backgroundColor: BraveColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: Container(decoration: BoxDecoration(color: Colors.black12), child: Center(child: Icon(Icons.videocam, size: 80, color: BraveColors.textSecondary)))),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(widget.title, style: TextStyle(color: BraveColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('$minutes:$seconds', style: TextStyle(color: BraveColors.textSecondary)),
                  const SizedBox(height: 12),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                    CircleAvatar(radius: 28, backgroundColor: BraveColors.surface, child: const Icon(Icons.mic_off)),
                    CircleAvatar(radius: 28, backgroundColor: Colors.red, child: const Icon(Icons.call_end)),
                    CircleAvatar(radius: 28, backgroundColor: BraveColors.surface, child: const Icon(Icons.speaker)),
                  ])
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
