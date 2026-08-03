import 'package:flutter/material.dart';

import '../../constants/appAssets.dart';
import '../../constants/size.dart';
import '../../models/quote_model.dart';
import '../../theme/app_theme.dart';

class qoute_widget extends StatelessWidget {
  const qoute_widget({
    super.key,
    required this.dailyQuote,
  });

  final QuoteModel dailyQuote;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: ScreenSize.height(context) * .28,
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

                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: ScreenSize.width(context) * .45,
                child: Text(
                  dailyQuote.text,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      height: 2,
                      wordSpacing: 1.5),
                ),
              ),
              Spacer(),
              Text('— ${dailyQuote.author}',
                  style: const TextStyle(
                      color: Colors.white70, fontSize: 13)),
            ],
          ),
        ),
        Positioned(
            bottom: 0,
            top: -80,
            right: -80,
            child: Image.asset(
              AppAssets.boy,
              width: ScreenSize.width(context)*.7,
              height: ScreenSize.height(context)*.6,
            ))
      ],
    );
  }
}
