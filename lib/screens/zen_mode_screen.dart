import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/quote_model.dart';

class ZenModeScreen extends StatefulWidget { 
  final Quote quote; 
  const ZenModeScreen({super.key, required this.quote}); 
  @override 
  State<ZenModeScreen> createState() => _ZenModeScreenState(); 
}

class _ZenModeScreenState extends State<ZenModeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  @override 
  void initState() {
    super.initState();
    // 4 second breathing cycle
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);
  }
  
  @override 
  void dispose() { 
    _controller.dispose(); 
    super.dispose(); 
  }

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E293B),
      appBar: AppBar(
        title: const Text("Zen Breathing", style: TextStyle(color: Colors.white)), 
        backgroundColor: Colors.transparent, 
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Expanding and contracting circle
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Container(
                width: 150 + (_controller.value * 150), 
                height: 150 + (_controller.value * 150),
                decoration: BoxDecoration(
                  shape: BoxShape.circle, 
                  color: const Color(0xFF6E85B2).withOpacity(0.2 + (_controller.value * 0.3))
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) => Text(
                    _controller.value > 0.5 ? "Breathe In..." : "Breathe Out...", 
                    style: const TextStyle(color: Colors.white70, fontSize: 24, fontStyle: FontStyle.italic)
                  ),
                ),
                const SizedBox(height: 60),
                Text(
                  "“${widget.quote.text}”", 
                  textAlign: TextAlign.center, 
                  style: GoogleFonts.playfairDisplay(fontSize: 28, color: Colors.white, height: 1.5)
                ),
              ],
            ).animate().fadeIn(duration: const Duration(seconds: 2)),
          ),
        ],
      ),
    );
  }
}
