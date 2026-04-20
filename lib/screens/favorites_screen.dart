import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../providers/quotes_provider.dart';
import '../widgets/fullscreen_quote_view.dart'; // We use the aesthetic view inside a container

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<QuotesProvider>(context);
    final favs = provider.favoriteQuotes;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text('Saved Quotes'),
        backgroundColor: Colors.transparent,
      ),
      body: favs.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border, size: 80, color: theme.colorScheme.onSurface.withOpacity(0.2)),
                  const SizedBox(height: 20),
                  Text(
                    "Your gallery is empty.",
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.5),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text("Double tap a quote in Daily to save it here.", style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          : AnimationLimiter(
              child: PageView.builder(
                scrollDirection: Axis.vertical,
                itemCount: favs.length,
                itemBuilder: (context, index) {
                  return FullscreenQuoteView(quote: favs[index], isActive: true);
                },
              ),
            ),
    );
  }
}
