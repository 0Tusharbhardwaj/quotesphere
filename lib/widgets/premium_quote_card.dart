import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../models/quote_model.dart';
import '../providers/quotes_provider.dart';
import '../providers/theme_provider.dart';

class PremiumQuoteCard extends StatefulWidget {
  final Quote quote;
  const PremiumQuoteCard({super.key, required this.quote});

  @override
  State<PremiumQuoteCard> createState() => _PremiumQuoteCardState();
}

class _PremiumQuoteCardState extends State<PremiumQuoteCard> {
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
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;
    final isFav = Provider.of<QuotesProvider>(context).isFavorite(widget.quote.id);

    return GestureDetector(
      onDoubleTap: () => _handleDoubleTap(context),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF1E293B), const Color(0xFF334155)]
                    : [const Color(0xFFEEF2FF), const Color(0xFFE0E7FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.format_quote, size: 40, color: theme.colorScheme.primary.withOpacity(0.5)),
                const SizedBox(height: 10),
                Text(
                  widget.quote.text,
                  style: theme.textTheme.titleLarge?.copyWith(
                    height: 1.4,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "- ${widget.quote.author}",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.secondary.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              widget.quote.category,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.secondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.redAccent : theme.colorScheme.onSurface.withOpacity(0.5),
                          ),
                          onPressed: () => Provider.of<QuotesProvider>(context, listen: false).toggleFavorite(widget.quote.id),
                        ),
                        IconButton(
                          icon: Icon(Icons.share_outlined, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                          onPressed: () => Share.share('${widget.quote.text}\n- ${widget.quote.author}'),
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),
          
          if (_showHeart)
            Icon(
              Icons.favorite,
              color: Colors.redAccent.withOpacity(0.8),
              size: 100,
            ).animate()
             .scale(duration: 300.ms, begin: const Offset(0.5, 0.5), end: const Offset(1.2, 1.2), curve: Curves.easeOutBack)
             .fadeOut(delay: 500.ms, duration: 300.ms),
        ],
      ),
    );
  }
}
