import 'package:calmind/presentation/music_page/music2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:calmind/utils/theme/bottom_nav_item.dart';
import 'package:calmind/utils/theme/app_theme.dart';

class MusicHomePage extends StatefulWidget {
  const MusicHomePage({super.key});

  @override
  State<MusicHomePage> createState() => _MusicHomePageState();
}

class _MusicHomePageState extends State<MusicHomePage> {
  int _index = 0;

  final _items = const [
    BottomNavItem(icon: Icons.home, label: "Anasayfa"),
    BottomNavItem(icon: Icons.emoji_emotions, label: "Modum"),
    BottomNavItem(icon: Icons.groups, label: "Topluluk"),
    BottomNavItem(icon: Icons.person, label: "Profil"),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          _HeaderAppBar(),
          SizedBox(height: 12),
          _CategoryChips(),
          SizedBox(height: 20),

          // ===== Senin İçin =====
          _SectionTitle(title: 'Senin İçin'),
          SizedBox(height: 12),
          _CardRow(
            items: [
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Uyku',
                title: 'Rüya\nTozları',
                duration: '25 Dakika',
                imageUrl: 'assets/images/chill.png',
              ),
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Rahatlama',
                title: 'Sonsuz\nHuzur',
                duration: '20 Dakika',
                imageUrl: 'assets/images/music2.png',
              ),
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Odaklanma',
                title: 'Kozmik\nDüşünce',
                duration: '18 Dakika',
                imageUrl: 'assets/images/music3.png',
              ),
            ],
          ),

          SizedBox(height: 20),

          // ===== Rahatlama Müzikleri =====
          _SectionTitle(title: 'Rahatlama Müzikleri'),
          SizedBox(height: 12),
          _CardRow(
            items: [
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Uyku',
                title: 'Rüya\nTozları',
                duration: '25 Dakika',
                imageUrl: 'assets/images/chill.png',
              ),
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Rahatlama',
                title: 'Sonsuz\nHuzur',
                duration: '20 Dakika',
                imageUrl: 'assets/images/music2.png',
              ),
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Odaklanma',
                title: 'Kozmik\nDüşünce',
                duration: '18 Dakika',
                imageUrl: 'assets/images/music3.png',
              ),
            ],
          ),

          SizedBox(height: 20),

          // ===== Uyku Müzikleri =====
          _SectionTitle(title: 'Uyku Müzikleri'),
          SizedBox(height: 12),
          _CardRow(
            items: [
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Uyku',
                title: 'Rüya\nTozları',
                duration: '25 Dakika',
                imageUrl: 'assets/images/chill.png',
              ),
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Rahatlama',
                title: 'Sonsuz\nHuzur',
                duration: '20 Dakika',
                imageUrl: 'assets/images/music2.png',
              ),
              _CardItem(
                tagBg: Color(0xFFFCD8CD),
                tagText: 'Odaklanma',
                title: 'Kozmik\nDüşünce',
                duration: '18 Dakika',
                imageUrl: 'assets/images/music3.png',
              ),
            ],
          ),
          SizedBox(height: 40),
        ],

      ),
      floatingActionButton: HeroMode(
        enabled: false,
        child: DiamondFAB(
          onPressed: () => debugPrint("Plus tapped"),
        ),),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomNavBar(
        items: _items,
        currentIndex: _index,
        onItemSelected: (i) => setState(() => _index = i),
        centerGapForFab: true,
        activeColor: AppTheme.indigo,
        inactiveColor: AppTheme.indigo.withOpacity(0.40),
        underlineColor: AppTheme.indigo,
      ),
    ),

    );

  }
}

/* -----------------------------------------------------
 * HEADER
 * ---------------------------------------------------*/
class _HeaderAppBar extends StatelessWidget {
  const _HeaderAppBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.center,
      child: Row(
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Center(
              child: Icon(Icons.chevron_left, color: const Color(0xFF687FE5)),
            ),
          ),
          const Spacer(),
          const Text(
            'Müzikler',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF687FE5),
              fontSize: 30,
              fontWeight: FontWeight.w700,
              height: 1.0,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: 24,
            height: 24,
            child: Center(
              child: Icon(Icons.search, color: const Color(0xFF687FE5)),
            ),
          ),
        ],
      ),
    );
  }
}

/* -----------------------------------------------------
 * CHIPS
 * ---------------------------------------------------*/
class _CategoryChips extends StatelessWidget {
  const _CategoryChips();

  @override
  Widget build(BuildContext context) {
    const chipTextStyle = TextStyle(
      color: Color(0xFF333333),
      fontSize: 12,
      fontWeight: FontWeight.w500,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const [
          _FilledChip(
            label: 'Hepsi',
            gradient: LinearGradient(
              begin: Alignment(0.00, 0.05),
              end: Alignment(1.00, 1.00),
              colors: [Color(0xFF687FE5), Color(0xA3687FE5)],
            ),
            borderColor: Color(0xFF7469B6),
            textStyle: chipTextStyle,
          ),
          SizedBox(width: 12),
          _OutlinedChip(label: 'Rahatlama', textStyle: chipTextStyle),
          SizedBox(width: 12),
          _OutlinedChip(label: 'Uyku', textStyle: chipTextStyle),
          SizedBox(width: 12),
          _OutlinedChip(label: 'Odaklanma', textStyle: chipTextStyle),
        ],
      ),
    );
  }
}

class _FilledChip extends StatelessWidget {
  final String label;
  final LinearGradient gradient;
  final Color borderColor;
  final TextStyle textStyle;

  const _FilledChip({
    required this.label,
    required this.gradient,
    required this.borderColor,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: ShapeDecoration(
        gradient: gradient,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: BorderSide(width: 1, color: borderColor),
        ),
      ),
      child: Text(label, style: textStyle),
    );
  }
}

class _OutlinedChip extends StatelessWidget {
  final String label;
  final TextStyle textStyle;

  const _OutlinedChip({required this.label, required this.textStyle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(width: 1, color: Color(0xFF333333)),
        ),
      ),
      child: Text(label, style: textStyle),
    );
  }
}

/* -----------------------------------------------------
 * BAŞLIK
 * ---------------------------------------------------*/
class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF333333),
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/* -----------------------------------------------------
 * CARD ROW
 * ---------------------------------------------------*/
class _CardRow extends StatelessWidget {
  final List<_CardItem> items;

  const _CardRow({required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) => _MusicCard(item: items[index]),
      ),
    );
  }
}

class _CardItem {
  final String imageUrl;
  final String tagText;
  final String title;
  final String duration;
  final Color tagBg;

  const _CardItem({
    required this.imageUrl,
    required this.tagText,
    required this.title,
    required this.duration,
    required this.tagBg,
  });
}

class _MusicCard extends StatelessWidget {
  final _CardItem item;

  const _MusicCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => MusicDetailPage(
              imagePath: item.imageUrl,
              title: item.title.replaceAll('\n', ' '),
              subtitle: '${item.tagText} • ${item.duration}',
            ),
          ),
        );
      },
      child: SizedBox(
        width: 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.asset(item.imageUrl, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: ShapeDecoration(
                color: item.tagBg,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                item.tagText,
                style: const TextStyle(
                  color: Color(0xFF333333),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF333333),
                fontSize: 12,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.duration,
              style: const TextStyle(
                color: Color(0xFF777777),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],

        ),

      ),
    );
  }
}