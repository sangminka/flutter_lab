import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StoreHome(),
    );
  }
}

class StoreHome extends StatefulWidget {
  const StoreHome({super.key});

  @override
  State<StoreHome> createState() => _StoreHomeState();
}

class _StoreHomeState extends State<StoreHome> {
  static const List<_Category> _categories = [
    _Category(
      label: 'Woman',
      topImage: 'assets/bag.jpeg',
      bottomImage: 'assets/fashion.jpeg',
    ),
    _Category(
      label: 'Men',
      topImage: 'assets/fashion.jpeg',
      bottomImage: 'assets/cloth.jpeg',
    ),
    _Category(
      label: 'Kids',
      topImage: 'assets/cloth.jpeg',
      bottomImage: 'assets/bag.jpeg',
    ),
    _Category(
      label: 'Sale',
      topImage: 'assets/bag.jpeg',
      bottomImage: 'assets/cloth.jpeg',
    ),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final selectedCategory = _categories[_selectedIndex];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 68,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              color: const Color(0xFFFFF3F6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (final entry in _categories.indexed)
                    _CategoryChip(
                      label: entry.$2.label,
                      selected: entry.$1 == _selectedIndex,
                      onTap: () {
                        setState(() {
                          _selectedIndex = entry.$1;
                        });
                      },
                    ),
                ],
              ),
            ),
            Expanded(
              child: _CategoryImage(
                key: ValueKey('${selectedCategory.label}-top'),
                imagePath: selectedCategory.topImage,
              ),
            ),
            const SizedBox(height: 2),
            Expanded(
              child: _CategoryImage(
                key: ValueKey('${selectedCategory.label}-bottom'),
                imagePath: selectedCategory.bottomImage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Category {
  const _Category({
    required this.label,
    required this.topImage,
    required this.bottomImage,
  });

  final String label;
  final String topImage;
  final String bottomImage;
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 62),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFF6F91) : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF283044),
              fontSize: 14,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryImage extends StatelessWidget {
  const _CategoryImage({
    super.key,
    required this.imagePath,
  });

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: SizedBox.expand(
        key: ValueKey(imagePath),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
