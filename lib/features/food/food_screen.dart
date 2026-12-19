
import 'dart:math';
import 'package:flutter/material.dart';

class FoodScreen extends StatefulWidget {
  const FoodScreen({super.key});

  @override
  State<FoodScreen> createState() => _FoodScreenState();
}

class _FoodScreenState extends State<FoodScreen> {
  String country = 'KR';
  String category = 'ALL';
  String? result;
List<String> remainingFoods = [];
List<String> sourceFoods = [];
  final random = Random();

  final Map<String, Map<String, List<String>>> foods = {
    'KR': {
      'ALL': ['치킨', '김치찌개', '삼겹살', '떡볶이', '비빔밥', '돈까스', '피자', '햄버거'],
      'KOREAN': ['김치찌개', '삼겹살', '비빔밥', '불고기', '된장찌개'],
      'CHINESE': ['짜장면', '짬뽕', '탕수육', '마라탕'],
      'JAPANESE': ['초밥', '라멘', '돈까스', '우동'],
      'WESTERN': ['피자', '파스타', '햄버거', '스테이크'],
      'SNACK': [
  '떡볶이 + 순대 + 튀김',
  '떡볶이 + 김밥',
  '로제떡볶이 + 주먹밥',
  '라볶이 + 김말이',
  '김밥 + 라면',
  '쫄면 + 군만두',
  '돈까스 + 쫄면',
  '길거리토스트',
  '불고기버거 세트',
  '후라이드치킨 + 감자튀김'
],
    },
    'US': {
      'ALL': ['Burger', 'Pizza', 'Tacos', 'BBQ Ribs', 'Fried Chicken', 'Hot Dog'],
      'LOCAL': ['Burger', 'BBQ Ribs', 'Hot Dog', 'Mac and Cheese'],
      'GLOBAL': ['Pizza', 'Sushi', 'Tacos', 'Pasta', 'Curry'],
    },
    'JP': {
      'ALL': ['寿司', 'ラーメン', 'カツ丼', 'うどん', 'カレーライス', '焼肉'],
      'LOCAL': ['寿司', 'ラーメン', 'カツ丼', 'うどん', '天ぷら'],
      'GLOBAL': ['ピザ', 'ハンバーガー', 'パスタ', 'タコス'],
    },
    'IT': {
      'ALL': ['Pizza', 'Pasta', 'Risotto', 'Lasagna', 'Gelato'],
      'LOCAL': ['Pizza', 'Pasta', 'Risotto', 'Lasagna'],
      'GLOBAL': ['Burger', 'Sushi', 'Tacos', 'Curry'],
    },
  };

  final Map<String, String> countryNames = {
    'KR': '🇰🇷 Korea',
    'US': '🇺🇸 USA',
    'JP': '🇯🇵 Japan',
    'IT': '🇮🇹 Italy',
  };

  final Map<String, List<String>> categories = {
    'KR': ['ALL', 'KOREAN', 'CHINESE', 'JAPANESE', 'WESTERN', 'SNACK'],
    'US': ['ALL', 'LOCAL', 'GLOBAL'],
    'JP': ['ALL', 'LOCAL', 'GLOBAL'],
    'IT': ['ALL', 'LOCAL', 'GLOBAL'],
  };

  String get categoryLabel {
    const labels = {
      'ALL': '전체',
      'KOREAN': '한식',
      'CHINESE': '중식',
      'JAPANESE': '일식',
      'WESTERN': '양식',
      'SNACK': '분식·패스트푸드',
      'LOCAL': '현지 음식',
      'GLOBAL': '분식·패스트푸드',
    };
    return labels[category] ?? category;
  }
void pickFood() {
  final options = category == 'ALL'
    ? foods[country]!.entries
        .where((entry) => entry.key != 'ALL')
        .expand((entry) => entry.value)
        .toSet()
        .toList()
    : foods[country]?[category] ?? [];

  setState(() {
    if (sourceFoods.length != options.length ||
        !sourceFoods.toSet().containsAll(options) ||
        !options.toSet().containsAll(sourceFoods)) {
      sourceFoods = List<String>.from(options);
      remainingFoods = List<String>.from(options);
    }

    if (remainingFoods.isEmpty) {
      remainingFoods = List<String>.from(options);
    }

    final index = random.nextInt(remainingFoods.length);
    result = remainingFoods.removeAt(index);
  });
}
  
  

  @override
  Widget build(BuildContext context) {
    final options = categories[country] ?? ['ALL'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('🍔 WHAT TO EAT?'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.public),
            onSelected: (value) {
              setState(() {
                country = value;
                category = 'ALL';
                result = null;
              });
            },
            itemBuilder: (_) => countryNames.entries.map((entry) {
              return PopupMenuItem(
                value: entry.key,
                child: Text(entry.value),
              );
            }).toList(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              '결정 장애 치료 시간!',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              '오늘은 PICKY가 정해준다.',
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
            const SizedBox(height: 25),
            Text(
              countryNames[country]!,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: options.map((item) {
                final selected = category == item;
                return ChoiceChip(
                  label: Text(
                    item == 'ALL' ? '전체' :
                    item == 'KOREAN' ? '한식' :
                    item == 'CHINESE' ? '중식' :
                    item == 'JAPANESE' ? '일식' :
                    item == 'WESTERN' ? '양식' :
                    item == 'LOCAL' ? '현지 음식' : '세계 음식',
                  ),
                  selected: selected,
                  onSelected: (_) {
                    setState(() {
                      category = item;
                      result = null;
                    });
                  },
                );
              }).toList(),
            ),
            const Spacer(),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: const Color(0xFF38264D),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  const Text("TODAY'S PICK",
                      style: TextStyle(color: Color(0xFFFFDF45))),
                  const SizedBox(height: 20),
                  Text(
                    result ?? '❓',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    result == null
                        ? '아직 결정하지 못했어?'
                        : '운명이다. 오늘은 이거 먹어!',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFFFDF45),
                  foregroundColor: const Color(0xFF211632),
                ),
                onPressed: pickFood,
                child: Text(
                  result == null ? '🎲 PICK FOR ME!' : '🔄 다시 뽑기!',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
