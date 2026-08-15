import 'package:flutter/material.dart';
import 'package:quotespark_app/domain/entities/quote_entity.dart';

import '../../constants/appAssets.dart';
import '../../constants/size.dart';
import '../../data/models/quote_model.dart';
import '../../theme/app_theme.dart';

class qoute_widget extends StatelessWidget {
  const qoute_widget({
    super.key,
    required this.dailyQuote,
  });

  final QuoteEntity dailyQuote;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: ScreenSize.height(context) * .25,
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
              const SizedBox(height: 8),
              SizedBox(
                width: ScreenSize.width(context) * .5,
                child: Text(
                  dailyQuote.text,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      wordSpacing: 1),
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
            top: -60,
            right: -65,
            child: Image.asset(
              AppAssets.boy,
              width: ScreenSize.width(context)*.76,
              height: ScreenSize.height(context)*.72,
            ))
      ],
    );
  }
}
