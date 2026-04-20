import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/quotes_provider.dart';
import '../widgets/fullscreen_quote_view.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quotesProvider = Provider.of<QuotesProvider>(context);
    final quotes = quotesProvider.quotes;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('QuoteSphere', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
          ),
        ],
      ),
      body: quotes.isEmpty
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  scrollDirection: Axis.vertical,
                  itemCount: quotes.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                    quotesProvider.addToRecentlyViewed(quotes[index].id);
                  },
                  itemBuilder: (context, index) {
                    final isQOTD = index == 0 && quotesProvider.currentMood == "All"; 
                    return FullscreenQuoteView(
                      quote: quotes[index],
                      isActive: index == _currentIndex,
                      isQuoteOfTheDay: isQOTD,
                    );
                  },
                ),
                
                // Slightly Transparent Mood Selector Overlay
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 60),
                    child: _buildMoodSelector(context, quotesProvider),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildMoodSelector(BuildContext context, QuotesProvider provider) {
    final moods = ["Motivated", "Happy", "Stressed", "Wisdom", "Love"];
    
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: moods.length + 1,
        itemBuilder: (context, index) {
          final isAll = index == 0;
          final mood = isAll ? "All" : moods[index - 1];
          final isActive = provider.currentMood == mood;

          return GestureDetector(
            onTap: () {
              provider.filterByMood(mood);
              _pageController.jumpToPage(0);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isActive 
                    ? Colors.white.withOpacity(0.3) 
                    : Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isActive ? Colors.white : Colors.white24,
                  width: 1,
                ),
              ),
              child: Text(
                mood,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.white70,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
