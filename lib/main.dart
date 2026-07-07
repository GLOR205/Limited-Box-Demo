import 'package:flutter/material.dart';

void main() => runApp(const LimitedBoxDemoApp());

/// -----------------------------------------------------------------------
/// LimitedBox demo — "MiniGram" stories bar
///
/// Real-world scenario: a horizontal "Stories" row (like Instagram /
/// WhatsApp) is built with a horizontally-scrolling ListView. Along the
/// scroll axis, ListView hands its children UNBOUNDED width constraints.
/// A raw circle avatar / icon card with no intrinsic size has no idea how
/// big to be in that situation. LimitedBox gives it a sane fallback
/// maxWidth/maxHeight to size itself against, WITHOUT affecting its size
/// in any other (already-bounded) context.
/// -----------------------------------------------------------------------
class LimitedBoxDemoApp extends StatelessWidget {
  const LimitedBoxDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LimitedBox Demo',
      theme: ThemeData(primarySwatch: Colors.deepPurple, useMaterial3: true),
      home: const StoryBarDemoScreen(),
    );
  }
}

class StoryBarDemoScreen extends StatefulWidget {
  const StoryBarDemoScreen({super.key});

  @override
  State<StoryBarDemoScreen> createState() => _StoryBarDemoScreenState();
}

class _StoryBarDemoScreenState extends State<StoryBarDemoScreen> {
  // ---- Property 1 & 2: maxWidth / maxHeight (default values below) ----
  double _maxWidth = 100;
  double _maxHeight = 100;

  bool _useAvatarIcon = true;

  final List<String> _names = [
    'Ama', 'Kofi', 'Zuri', 'Iman', 'Chidi', 'Lupe', 'Noa', 'Aria'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MiniGram — Stories Bar')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'This horizontal ListView gives each child UNBOUNDED width. '
              'The avatar below has no intrinsic size, so it relies on '
              'LimitedBox to know how big to be.',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 12),

          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _names.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      LimitedBox(
                        maxWidth: _maxWidth,
                        maxHeight: _maxHeight,
                        child: _useAvatarIcon
                            ? CircleAvatar(
                                // radius is deliberately huge — LimitedBox
                                // is what actually caps the final size.
                                radius: 200,
                                backgroundColor: Colors.deepPurple.shade200,
                                child: Text(
                                  _names[index][0],
                                  style: const TextStyle(
                                      fontSize: 28, color: Colors.white),
                                ),
                              )
                            : Container(
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade300,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.image,
                                    color: Colors.white, size: 36),
                              ),
                      ),
                      const SizedBox(height: 4),
                      Text(_names[index], style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                );
              },
            ),
          ),

          const Divider(height: 32),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Live-adjust LimitedBox properties',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),

                Text('maxWidth: ${_maxWidth.toStringAsFixed(0)}  (default: 100)'),
                Slider(
                  value: _maxWidth,
                  min: 30,
                  max: 150,
                  divisions: 24,
                  label: _maxWidth.toStringAsFixed(0),
                  onChanged: (v) => setState(() => _maxWidth = v),
                ),

                Text('maxHeight: ${_maxHeight.toStringAsFixed(0)}  (default: 100)'),
                Slider(
                  value: _maxHeight,
                  min: 30,
                  max: 150,
                  divisions: 24,
                  label: _maxHeight.toStringAsFixed(0),
                  onChanged: (v) => setState(() => _maxHeight = v),
                ),

                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                      'child: CircleAvatar (on) vs. Icon card (off)'),
                  value: _useAvatarIcon,
                  onChanged: (v) => setState(() => _useAvatarIcon = v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
