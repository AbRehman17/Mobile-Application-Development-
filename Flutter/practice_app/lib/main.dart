// import 'dart:async';

// import 'package:flutter/material.dart';

// void main() => runApp(
//   const MaterialApp(
//     home: Scaffold(body: Center(child: Clock())),
//   ),
// );

// class Clock extends StatefulWidget {
//   const Clock({super.key});

//   @override
//   State<Clock> createState() => _ClockState();
// }

// class _ClockState extends State<Clock> {
//   late Timer _timer;

//   @override
//   void initState() {
//     super.initState();
//     _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final t = DateTime.now().toString();
//     return Text(t.substring(11, 19), style: const TextStyle(fontSize: 48));
//     // return Center(
//     //   child: Container(
//     //     padding: const EdgeInsets.all(16),
//     //     color: Colors.amber,
//     //     child: const Text('Hello', style: TextStyle(fontSize: 32)),
//     //   ),
//     // );
//   }
// }

// import 'package:flutter/material.dart';

// void main() => runApp(
//   const MaterialApp(
//     home: Scaffold(body: Center(child: Swap())),
//   ),
// );

// class Tile extends StatefulWidget {
//   const Tile(this.label, {super.key});
//   final String label;

//   @override
//   State<Tile> createState() => _TileState();
// }

// class _TileState extends State<Tile> {
//   int taps = 0; // yaaddasht State mein

//   @override
//   Widget build(BuildContext context) => ElevatedButton(
//     onPressed: () => setState(() => taps++),
//     child: Text('${widget.label}: $taps'),
//   );
// }

// class Swap extends StatefulWidget {
//   const Swap({super.key});

//   @override
//   State<Swap> createState() => _SwapState();
// }

// class _SwapState extends State<Swap> {
//   var tiles = [Tile('A', key: ValueKey('A')), Tile('B', key: ValueKey('B'))];
//   // var tiles = [Tile('A'), Tile('B', key: ValueKey('B'))];
//   void swap() => setState(() => tiles = tiles.reversed.toList());

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Row(mainAxisAlignment: MainAxisAlignment.center, children: tiles),
//         ElevatedButton(onPressed: swap, child: const Text('Go')),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(
    home: Scaffold(body: SafeArea(child: Demo())),
  ),
);

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 250,
        height: 350,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 10,
              left: 12,
              child: Column(
                children: const [
                  Text(
                    'A',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Icon(Icons.star, size: 28, color: Colors.black),
                ],
              ),
            ),
            const Center(
              child: Icon(Icons.star, size: 120, color: Colors.black),
            ),
            Positioned(
              bottom: 10,
              right: 12,
              child: Row(children: [Text('data')]),
            ),
          ],
        ),
      ),
    );
  }
}
