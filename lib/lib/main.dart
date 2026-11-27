import 'package:flutter/material.dart';

void main() {
  runApp(const AyatApp());
}

const Color ayatGreen = Color(0xFF123D32);
const Color ayatGold = Color(0xFFE7CC88);
const Color ayatIvory = Color(0xFFF6F0E3);

class AyatApp extends StatefulWidget {
  const AyatApp({super.key});

  @override
  State<AyatApp> createState() => _AyatAppState();
}

class _AyatAppState extends State<AyatApp> {
  bool isArabic = true;
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'آيات | AYAT',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ayatGreen,
          brightness: isDark ? Brightness.dark : Brightness.light,
        ),
        scaffoldBackgroundColor:
            isDark ? const Color(0xFF101B17) : ayatIvory,
        fontFamily: null,
      ),
      home: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: AyatHomePage(
          isArabic: isArabic,
          isDark: isDark,
          onLanguageChanged: (value) => setState(() => isArabic = value),
          onThemeChanged: (value) => setState(() => isDark = value),
        ),
      ),
    );
  }
}

class AyatHomePage extends StatefulWidget {
  const AyatHomePage({
    super.key,
    required this.isArabic,
    required this.isDark,
    required this.onLanguageChanged,
    required this.onThemeChanged,
  });

  final bool isArabic;
  final bool isDark;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<AyatHomePage> createState() => _AyatHomePageState();
}

class _AyatHomePageState extends State<AyatHomePage> {
  int selectedTab = 0;

  String get t => widget.isArabic ? 'الرئيسية' : 'Home';

  @override
  Widget build(BuildContext context) {
    final isArabic = widget.isArabic;
    final textColor = widget.isDark ? Colors.white : ayatGreen;
    final muted = widget.isDark ? Colors.white70 : const Color(0xFF65756B);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ayatGreen,
        foregroundColor: const Color(0xFFF2D9A0),
        elevation: 0,
        title: const Text(
          'آيَات  |  AYAT',
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1),
        ),
        actions: [
          IconButton(
            tooltip: isArabic ? 'تغيير اللغة' : 'Change language',
            onPressed: () => widget.onLanguageChanged(!isArabic),
            icon: const Icon(Icons.language),
          ),
          IconButton(
            tooltip: isArabic ? 'تغيير المظهر' : 'Toggle theme',
            onPressed: () => widget.onThemeChanged(!widget.isDark),
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: selectedTab == 0
          ? _buildHome(context, isArabic, textColor, muted)
          : _buildPlaceholder(context, isArabic, textColor, muted),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: isArabic ? 'الرئيسية' : 'Home',
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: isArabic ? 'القرآن' : 'Quran',
          ),
          NavigationDestination(
            icon: const Icon(Icons.search),
            label: isArabic ? 'البحث' : 'Search',
          ),
          NavigationDestination(
            icon: const Icon(Icons.bookmark_border),
            selectedIcon: const Icon(Icons.bookmark),
            label: isArabic ? 'المفضلة' : 'Saved',
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: isArabic ? 'الإعدادات' : 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildHome(
    BuildContext context,
    bool ar,
    Color textColor,
    Color muted,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
      children: [
        Text(
          ar ? 'السلام عليكم ورحمة الله وبركاته' : 'Peace be upon you',
          style: TextStyle(color: muted, fontSize: 13),
        ),
        const SizedBox(height: 7),
        Text(
          ar ? 'رفيقك مع القرآن' : 'Your companion with the Quran',
          style: TextStyle(
            color: textColor,
            fontSize: 25,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          ar
              ? 'ابدأ يومك بآية، واجعل القرآن رفيق دربك.'
              : 'Begin your day with a verse. Keep the Quran close.',
          style: TextStyle(color: muted, height: 1.5),
        ),
        const SizedBox(height: 22),
        _dailyVerseCard(ar),
        const SizedBox(height: 16),
        _continueCard(ar),
        const SizedBox(height: 22),
        Text(
          ar ? 'استكشف آيات' : 'Explore AYAT',
          style: TextStyle(
            color: textColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.65,
          children: [
            _quickTile(Icons.menu_book, ar ? 'القرآن الكريم' : 'The Quran'),
            _quickTile(Icons.translate, ar ? 'الترجمة' : 'Translation'),
            _quickTile(Icons.bookmark, ar ? 'المفضلة' : 'Bookmarks'),
            _quickTile(Icons.calendar_month, ar ? 'وردي اليومي' : 'Daily reading'),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            const Icon(Icons.offline_pin, color: Color(0xFF3E8068)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                ar
                    ? 'القراءة والترجمة مصممتان للعمل دون إنترنت بعد تثبيت حزمة المحتوى.'
                    : 'Reading and translation will work offline after the content pack is installed.',
                style: TextStyle(color: muted, fontSize: 12, height: 1.5),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _dailyVerseCard(bool ar) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: ayatIvory,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2D8C5)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: ayatGreen),
              const SizedBox(width: 8),
              Text(
                ar ? 'آية اليوم' : 'Verse of the day',
                style: const TextStyle(
                  color: ayatGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              const Icon(Icons.bookmark_border, color: ayatGreen),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'سيظهر نص الآية هنا',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ayatGreen,
              fontSize: 25,
              height: 1.8,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            ar ? 'اسم السورة · رقم الآية' : 'Surah name · Verse number',
            style: const TextStyle(color: Color(0xFF65756B), fontSize: 12),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: Color(0xFFD9D0BE)),
          ),
          Text(
            ar
                ? 'ستظهر ترجمة معاني الآية باللغة الإنجليزية هنا.'
                : 'The English meaning of the verse will appear here.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF42574C),
              fontSize: 14,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            ar ? 'ترجمة معاني الآية' : 'Meaning translation',
            style: const TextStyle(color: Color(0xFF7B796D), fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _continueCard(bool ar) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: ayatGreen,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.menu_book, color: ayatGold),
              const SizedBox(width: 8),
              Text(
                ar ? 'متابعة القراءة' : 'Continue reading',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            ar ? 'لم تبدأ القراءة بعد' : 'You have not started reading yet',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            ar
                ? 'سيُحفظ آخر موضع قراءة على جهازك.'
                : 'Your last reading position will be saved on this device.',
            style: const TextStyle(color: Color(0xFFD9C9A6), fontSize: 12),
          ),
          const SizedBox(height: 14),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: ayatGold,
                foregroundColor: ayatGreen,
              ),
              onPressed: () => setState(() => selectedTab = 1),
              child: Text(ar ? 'ابدأ القراءة' : 'Start reading'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickTile(IconData icon, String label) {
    return Material(
      color: widget.isDark ? const Color(0xFF1D3028) : Colors.white,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        borderRadius: BorderRadius.circular(17),
        onTap: () => setState(() => selectedTab = label.contains('بحث') ? 2 : 1),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(icon, color: ayatGold),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: widget.isDark ? Colors.white : ayatGreen,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(
    BuildContext context,
    bool ar,
    Color textColor,
    Color muted,
  ) {
    final labels = ar
        ? ['القرآن الكريم', 'البحث في القرآن', 'الآيات المحفوظة', 'الإعدادات']
        : ['The Holy Quran', 'Search the Quran', 'Saved verses', 'Settings'];
    final index = selectedTab - 1;
    final title = labels[index.clamp(0, labels.length - 1)];

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.construction, size: 42, color: ayatGold),
            const SizedBox(height: 14),
            Text(
              title,
              style: TextStyle(
                color: textColor,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              ar
                  ? 'هذه الشاشة ضمن مراحل التطوير التالية.'
                  : 'This screen is planned for the next development phase.',
              textAlign: TextAlign.center,
              style: TextStyle(color: muted),
            ),
          ],
        ),
      ),
    );
  }
}
