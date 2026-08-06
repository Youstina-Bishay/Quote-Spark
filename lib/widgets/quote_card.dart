import 'package:flutter/material.dart';
import 'package:quotespark_app/constants/appAssets.dart';
import '../models/quote_model.dart';
import '../theme/app_theme.dart';

/// كارت اقتباس صغير بيتحط في الليست (Favorites / Home)
/// بيعمل Scale animation بسيطة لما المستخدم يضغط عليه
class QuoteCard extends StatefulWidget {
  final QuoteModel quote;
  final VoidCallback onTap;
  final VoidCallback? onFavoriteTap;

  const QuoteCard({
    super.key,
    required this.quote,
    required this.onTap,
    this.onFavoriteTap,
  });

  @override
  State<QuoteCard> createState() => _QuoteCardState();
}

class _QuoteCardState extends State<QuoteCard> {
  double _scale = 1.0;

  void _setScale(double value) => setState(() => _scale = value);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setScale(0.97),
      onTapUp: (_) {
        _setScale(1.0);
        widget.onTap();
      },
      onTapCancel: () => _setScale(1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        child: Hero(
          tag: 'quote_${widget.quote.id}',
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                  image: AssetImage(
                    AppAssets.qouteBack3,
                  ),
                  colorFilter: ColorFilter.mode(Colors.black.withOpacity(.4), BlendMode.darken),
                  fit: BoxFit.fill),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                    Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: widget.onFavoriteTap,
                        child: Icon(
                          widget.quote.isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: const Color(0xffff5f96),
                          size: 20,
                        ),
                      ),
                    ),
                const SizedBox(height: 12),

                Text(
                  widget.quote.text,
                  maxLines: 4,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 30,),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '— ${widget.quote.author}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11.5,
                      fontStyle: FontStyle.italic,
                    ),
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
