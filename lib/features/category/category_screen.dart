
import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({
    super.key,
    required this.title,
    required this.emoji,
    required this.isEnglish,
  });

  final String title;
  final String emoji;
  final bool isEnglish;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF211632),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 76)),
              const SizedBox(height: 24),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                isEnglish
                    ? 'Something fun is coming!'
                    : '재미있는 기능을 준비하고 있어!',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 30),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: Text(isEnglish ? 'GO BACK' : '돌아가기'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
