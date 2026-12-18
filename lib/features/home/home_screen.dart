
import 'package:flutter/material.dart';
import '../../core/theme/picky_theme.dart';
import '../category/category_screen.dart';
import '../food/food_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.isEnglish,
    required this.onToggleLanguage,
  });

  final bool isEnglish;
  final VoidCallback onToggleLanguage;

  @override
  Widget build(BuildContext context) {
    final items = <_HomeItem>[
      _HomeItem('🍔', isEnglish ? 'What to eat?' : '뭐 먹지?',
          isEnglish ? 'End the food debate' : '음식 고민 끝!', PickyColors.yellow),
      _HomeItem('🤪', isEnglish ? 'What to do?' : '뭐 하지?',
          isEnglish ? 'Pick something fun' : '오늘의 놀거리', PickyColors.lavender),
      _HomeItem('🎲', isEnglish ? 'Random games' : '랜덤 게임',
          isEnglish ? 'Leave it to fate' : '운명에 맡겨!', PickyColors.pink),
      _HomeItem('❤️', isEnglish ? 'Couples' : '커플·부부',
          isEnglish ? 'Play together' : '둘이서 놀자!', PickyColors.mint),
      _HomeItem('🤣', isEnglish ? 'Friends & groups' : '친구·모임',
          isEnglish ? 'Who gets picked?' : '오늘의 희생양은?', PickyColors.orange),
      _HomeItem('🍀', 'LOTTO PICK',
          isEnglish ? 'Pick lucky numbers' : '행운 번호 뽑기', PickyColors.blue),
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('PICKY!',
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
                  const Spacer(),
                  IconButton(
                    onPressed: onToggleLanguage,
                    icon: const Icon(Icons.language_rounded),
                  ),
                  const Icon(Icons.settings_rounded, color: Colors.white70),
                ],
              ),
              const SizedBox(height: 28),
              Text(isEnglish ? "Can't decide? 🤨" : '결정 못 했어? 🤨',
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
              const SizedBox(height: 5),
              Text('JUST PICK IT!',
                  style: const TextStyle(
                    color: PickyColors.yellow,
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                  )),
              const SizedBox(height: 8),
              Text(
                isEnglish ? 'Less thinking. More fun.' : '고민은 짧게, 재미는 길게!',
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: PickyColors.surface,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    const Text('🍗', style: TextStyle(fontSize: 42)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(isEnglish ? "TODAY'S PICK" : '🔥 오늘의 PICK',
                              style: const TextStyle(
                                  color: PickyColors.yellow,
                                  fontWeight: FontWeight.w800)),
                          const SizedBox(height: 5),
                          Text(isEnglish ? 'Chicken. No debate.' : '오늘 저녁은 치킨!',
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.w900)),
                          Text(isEnglish ? 'The decision has been made.' : '반박은 받지 않는다.',
                              style: const TextStyle(color: Colors.white60)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(isEnglish ? 'PICK YOUR FUN' : '뭐 하고 놀까?',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              const SizedBox(height: 14),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.23,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Material(
                    color: item.color,
                    borderRadius: BorderRadius.circular(22),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => index == 0 ? const FoodScreen() : CategoryScreen(
                            title: item.title,
                            emoji: item.emoji,
                            isEnglish: isEnglish,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.emoji, style: const TextStyle(fontSize: 31)),
                            const Spacer(),
                            Text(item.title,
                                style: const TextStyle(
                                  color: Color(0xFF30263F),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 17,
                                )),
                            const SizedBox(height: 3),
                            Text(item.subtitle,
                                style: const TextStyle(
                                  color: Color(0xFF51465F),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                )),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeItem {
  const _HomeItem(this.emoji, this.title, this.subtitle, this.color);
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
}
