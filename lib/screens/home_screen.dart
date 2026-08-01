import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/category_chip.dart';
import 'quote_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slideAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dailyQuote = AppData.dailyQuote;

    return SafeArea(
      child: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Good Morning,',
                            style: TextStyle(
                                color: AppColors.textSecondary, fontSize: 13)),
                        Text('Youstina 👋',
                            style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Row(
                      children: [
                        _iconButton(Icons.search_rounded),
                        const SizedBox(width: 10),
                        _iconButton(Icons.settings_rounded),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Daily Inspiration',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 13)),
                          Icon(Icons.format_quote_rounded,
                              color: Colors.white54),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        dailyQuote.text,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text('— ${dailyQuote.author}',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                        child: _actionButton(Icons.refresh_rounded, 'New Quote')),
                    const SizedBox(width: 12),
                    Expanded(child: _actionButton(Icons.share_rounded, 'Share')),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _actionButton(
                            Icons.favorite_rounded, 'Favorite',
                            isHighlighted: true)),
                  ],
                ),
                const SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Categories',
                        style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    Text('See All',
                        style: TextStyle(color: AppColors.purple, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: AppData.categories
                      .map((c) => CategoryChip(category: c))
                      .toList(),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: AppColors.textPrimary, size: 20),
    );
  }

  Widget _actionButton(IconData icon, String label,
      {bool isHighlighted = false}) {
    return GestureDetector(
      onTap: () {
        if (label == 'New Quote') return;
        if (icon == Icons.favorite_rounded) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  QuoteDetailsScreen(quote: AppData.dailyQuote),
            ),
          );
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isHighlighted
              ? AppColors.pink.withOpacity(0.15)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon,
                color: isHighlighted ? AppColors.pink : AppColors.textPrimary,
                size: 20),
            const SizedBox(height: 6),
            Text(label,
                style: TextStyle(
                    color: isHighlighted
                        ? AppColors.pink
                        : AppColors.textSecondary,
                    fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
