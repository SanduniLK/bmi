import 'package:flutter/material.dart';
import 'dart:math';

class MoveBoy extends StatefulWidget {
  const MoveBoy({super.key});

  @override
  State<MoveBoy> createState() => _MoveBoyState();
}

class _MoveBoyState extends State<MoveBoy> {
  double top = 100;
  double left = 100;

  void moveBoy() {
    setState(() {
      top = Random().nextDouble() * 400;
      left = Random().nextDouble() * 250;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Moving Boy")),
      body: SingleChildScrollView(
        child: GestureDetector(
          onTap: moveBoy,
          child: SizedBox.expand( // ✅ gives fixed size to avoid infinite layout
            child: Stack(
              children: [
                AnimatedPositioned(
                  top: top,
                  left: left,
                  duration: const Duration(milliseconds: 500),
                  child: Image.asset(
                    'assets/img/hii.png', // ✅ correct path
                    width: 100,
                    height: 100,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
