import 'dart:ui';

import 'package:flutter/material.dart';

import '../../constants/size.dart';

class SpeechBubbleCard extends StatelessWidget {
  final String text;
  final String author;

  const SpeechBubbleCard({
    required this.text,
    required this.author,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 1,
          sigmaY: 1,
        ),
        child: Container(
          width: ScreenSize.width(context)*.7,
          height: ScreenSize.height(context)*.5,

          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            color: Colors.white.withOpacity(.08),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(.15),
                Colors.white.withOpacity(.05),
              ],
            ),

            border: Border.all(
              color: Colors.white.withOpacity(.3),
              width: 1.2,
            ),

            boxShadow: [
              BoxShadow(
                color: const Color(0xff8B5CF6).withOpacity(.25),
                blurRadius: 30,
                spreadRadius: 2,
              ),
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Icon(
                Icons.format_quote,
                color: Colors.white,
                size: 34,
              ),

              const SizedBox(height: 18),

              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  height: 1.55,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "— $author",
                style: TextStyle(
                  color: Colors.white.withOpacity(.65),
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
