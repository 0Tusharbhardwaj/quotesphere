import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/quote_model.dart';
import '../providers/theme_provider.dart';
import 'package:provider/provider.dart';

class FocusModeScreen extends StatelessWidget {
  final Quote quote;
  const FocusModeScreen({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;
    final bgColor = isDark ? Colors.black : Colors.white;
    final fgColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      body: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          color: Colors.transparent, // Capture taps
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.format_quote, size: 60, color: fgColor.withOpacity(0.2)),
              const SizedBox(height: 30),
              Text(
                quote.text,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: fgColor,
                  height: 1.3,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(duration: 1000.ms).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 40),
              Text(
                "- ${quote.author}",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: fgColor.withOpacity(0.7),
                ),
              ).animate().fadeIn(delay: 800.ms),
              const SizedBox(height: 60),
              Text(
                "Tap anywhere to exit",
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: fgColor.withOpacity(0.3),
                ),
              ).animate().fadeIn(delay: 1500.ms),
            ],
          ),
        ),
      ),
    );
  }
}
