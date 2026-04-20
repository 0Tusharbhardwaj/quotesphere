import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:share_plus/share_plus.dart';

import '../models/quote_model.dart';
import '../providers/quotes_provider.dart';
import '../providers/theme_provider.dart';
import '../screens/zen_mode_screen.dart';

class FullscreenQuoteView extends StatefulWidget {
  final Quote quote;
  final bool isActive;
  final bool isQuoteOfTheDay;
  
  const FullscreenQuoteView({super.key, required this.quote, this.isActive = true, this.isQuoteOfTheDay = false});

  @override
  State<FullscreenQuoteView> createState() => _FullscreenQuoteViewState();
}

class _FullscreenQuoteViewState extends State<FullscreenQuoteView> {
  bool _showHeart = false;

  void _handleDoubleTap(BuildContext context) {
    Provider.of<QuotesProvider>(context, listen: false).toggleFavorite(widget.quote.id);
    setState(() {
      _showHeart = true;
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _showHeart = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isFav = Provider.of<QuotesProvider>(context).isFavorite(widget.quote.id);
    
    // Provide a beautiful deterministic random image per quote
    final String seed = widget.quote.id.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
    final imageUrl = 'https://picsum.photos/seed/$seed/800/1600';

    return GestureDetector(
      onDoubleTap: () => _handleDoubleTap(context),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image with Ken Burns effect if active
          Container(
             decoration: const BoxDecoration(color: Colors.black),
             child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: theme.colorScheme.surface),
            ).animate(target: widget.isActive ? 1 : 0)
             .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.15, 1.15), duration: 20000.ms, curve: Curves.linear),
          ),
          
          // Heavy Gradient Overlay for Text Readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.1),
                  Colors.black.withOpacity(0.6),
                  Colors.black.withOpacity(0.9),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.4, 1.0],
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 48.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (widget.isQuoteOfTheDay)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      margin: const EdgeInsets.only(bottom: 24),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white54)),
                      child: const Text("🌟 Quote of the Day", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                    ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2, end: 0),
                  
                  // Text Content
                  Text(
                    "“${widget.quote.text}”",
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1, end: 0, curve: Curves.easeOut),
                  
                  const SizedBox(height: 24),
                  
                  Text(
                    "— ${widget.quote.author}",
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white70,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1.5,
                    ),
                  ).animate().fadeIn(delay: 400.ms),
                  
                  const SizedBox(height: 60),

                  // Actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        iconSize: 32,
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.redAccent : Colors.white,
                        ),
                        onPressed: () => Provider.of<QuotesProvider>(context, listen: false).toggleFavorite(widget.quote.id),
                      ).animate(target: isFav ? 1 : 0).scale(duration: 200.ms, curve: Curves.easeOutBack),
                      const SizedBox(width: 30),
                      IconButton(
                        iconSize: 32,
                        icon: const Icon(Icons.share_outlined, color: Colors.white),
                        onPressed: () => Share.share('${widget.quote.text}\n- ${widget.quote.author}'),
                      ),
                      const SizedBox(width: 30),
                      IconButton(
                        iconSize: 32,
                        icon: const Icon(Icons.self_improvement, color: Colors.white),
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ZenModeScreen(quote: widget.quote))),
                      ),
                    ],
                  ).animate().fadeIn(delay: 600.ms),
                  const SizedBox(height: 20),
                  // Subtle Swipe up indicator
                  Column(
                    children: [
                      Text("Swipe for more", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
                      Icon(Icons.keyboard_arrow_up, color: Colors.white.withOpacity(0.4), size: 16),
                    ],
                  ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                   .slideY(begin: 0.1, end: -0.2, duration: 1000.ms)
                   .fadeIn(delay: 1500.ms),
                ],
              ),
            ),
          ),

          // Double Tap Heart Burst
          if (_showHeart)
            Center(
              child: Icon(
                Icons.favorite,
                color: Colors.white.withOpacity(0.9),
                size: 150,
              ).animate()
               .scale(duration: 400.ms, begin: const Offset(0.0, 0.0), end: const Offset(1.2, 1.2), curve: Curves.elasticOut)
               .fadeOut(delay: 600.ms, duration: 400.ms),
            ),
        ],
      ),
    );
  }
}
