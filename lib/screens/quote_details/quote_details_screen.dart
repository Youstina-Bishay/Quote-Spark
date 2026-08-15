import 'package:flutter/material.dart';
import 'package:quotespark_app/screens/quote_details/speechBubbleCard.dart';
import '../../constants/appAssets.dart';
import '../../data/models/quote_model.dart';
import '../../theme/app_theme.dart';
import 'animatedIconButton.dart';
import 'circleButton.dart';

class QuoteDetailsScreen extends StatefulWidget {
  final QuoteModel quote;

  const QuoteDetailsScreen({
    super.key,
    required this.quote,
  });

  @override
  State<QuoteDetailsScreen> createState() => _QuoteDetailsScreenState();
}

class _QuoteDetailsScreenState extends State<QuoteDetailsScreen> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.quote.isFavorite;
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
      widget.quote.isFavorite = _isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          /// Background
          Positioned.fill(
            child: Image.asset(
              AppAssets.qouteBack2,
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(.25),
            ),
          ),

          /// Main Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              child: Column(
                children: [
                  /// Back Button
                  Row(
                    children: [
                      circleButton(
                        Icons.arrow_back_rounded,
                            () => Navigator.pop(context),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  Align(
                    alignment: Alignment.topLeft,
                    child: Hero(
                      tag: 'quote_${widget.quote.id}',
                      child: SpeechBubbleCard(
                        text: widget.quote.text,
                        author: widget.quote.author,
                      ),
                    ),
                  ),

                  const Spacer(),

                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.5),
                        width: 1.5,
                      ),
                      image: DecorationImage(
                        image: AssetImage(AppAssets.girl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          /// Right Buttons
          Positioned(
            right: 22,
            top: MediaQuery.of(context).size.height * .33,
            child: Column(
              children: [
                AnimatedIconButton(
                  icon: _isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: AppColors.secondary,
                  onTap: _toggleFavorite,
                ),

                const SizedBox(height: 14),

                AnimatedIconButton(
                  icon: Icons.share_rounded,
                  color: Colors.white,
                  onTap: () {},
                ),

                const SizedBox(height: 14),

                AnimatedIconButton(
                  icon: Icons.copy_rounded,
                  color: Colors.white,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}