import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotespark_app/constants/size.dart';
import 'package:quotespark_app/presentation/cubit/quote_cubit.dart';
import 'package:quotespark_app/presentation/cubit/quote_state.dart';
import 'package:quotespark_app/screens/home/qoute_widget.dart';
import '../../data/app_data.dart';
import '../../theme/app_theme.dart';
import '../quote_details/quote_details_screen.dart';
import 'categoriesRow.dart';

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

    context.read<QuoteCubit>().getDailyQuote();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )
      ..forward();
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
    return SafeArea(
      child: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(15),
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

                  ],
                ),
                const SizedBox(height: 24),
                BlocBuilder<QuoteCubit, QuoteState>(
                  builder: (context, state) {
                    if (state.status == Status.loading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (state.status == Status.error) {
                      return Text(
                        state.errorMessage ?? 'Something went wrong',);
                    }

                    if (state.status == Status.success) {
                      return qoute_widget(dailyQuote: state.dailyQuote!);

                  }
                    return const SizedBox.shrink();
                  },

                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _actionButton(
                        CupertinoIcons.refresh_circled_solid, 'New Quote'),
                    const SizedBox(width: 12),
                    _actionButton(Icons.share_outlined, 'Share'),
                    const SizedBox(width: 12),
                    _actionButton(Icons.favorite, 'Favorite',
                        isHighlighted: true),
                  ],
                ),
                const SizedBox(height: 28),
                CategoriesRow(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

    );
  }

  Widget _actionButton(IconData icon, String label,
      {bool isHighlighted = false}) {
    return GestureDetector(
      onTap: () {
        if (label == 'New Quote'){
          context.read<QuoteCubit>().getDailyQuote();
          return;
        }
        if (icon == Icons.favorite_rounded) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => QuoteDetailsScreen(quote: AppData.dailyQuote),
            ),
          );
        }
      },
      child: AnimatedContainer(
        height: ScreenSize.height(context) * .1,
        width: ScreenSize.width(context) * .25,
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 0),
        decoration: BoxDecoration(
          color: isHighlighted
              ? AppColors.secondary.withOpacity(0.15)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon,
                color: isHighlighted ? AppColors.secondary : AppColors
                    .textPrimary,
                size: 20),
            const SizedBox(height: 6),
            Text(label,
                style: TextStyle(
                    color: isHighlighted
                        ? AppColors.secondary
                        : AppColors.textSecondary,
                    fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

