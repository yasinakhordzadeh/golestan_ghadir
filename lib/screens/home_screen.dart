import 'dart:async';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'etam_screen.dart';
import 'media_literacy_screen.dart';
import 'news_screen.dart';
import 'sadaqah_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onOpenDrawer,
    required this.onOpenNotifications,
    required this.onSelectTab,
  });

  final VoidCallback onOpenDrawer;
  final VoidCallback onOpenNotifications;
  final ValueChanged<int> onSelectTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _bannerController = PageController();
  Timer? _autoSlideTimer;
  int _currentSlide = 0;

  @override
  void initState() {
    super.initState();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || !_bannerController.hasClients) return;
      final next = (_currentSlide + 1) % MockData.homeSliderBanners.length;
      _bannerController.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final unread = appState.unreadNotificationsCount;

    return Column(
      children: [
        // هدر سبز بالا با نقش هندسی، عنوان لاله‌زار، خوش‌آمدگویی و زنگوله اعلان
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                GolestanColors.deepEmerald,
                GolestanColors.darkGreen,
                GolestanColors.primaryGreen,
              ],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(26),
            ),
            boxShadow: [
              BoxShadow(
                color: GolestanColors.darkGreen.withValues(alpha: 0.24),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(26),
            ),
            child: Stack(
              children: [
                const Positioned.fill(
                  child: CustomPaint(
                    painter: IslamicPatternPainter(opacity: 0.08, spacing: 36),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                onPressed: widget.onOpenDrawer,
                                icon: const Icon(
                                  Icons.menu_rounded,
                                  color: Colors.white,
                                ),
                                tooltip: 'منو',
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    MockData.appTitle,
                                    style: GolestanFonts.display(
                                      fontSize: 24,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    MockData.appSubtitle,
                                    style: GolestanFonts.naskh(
                                      fontSize: 13.5,
                                      color: GolestanColors.warmGold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Stack(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: IconButton(
                                    onPressed: widget.onOpenNotifications,
                                    icon: const Icon(
                                      Icons.notifications_rounded,
                                      color: Colors.white,
                                    ),
                                    tooltip: 'اعلان‌ها',
                                  ),
                                ),
                                if (unread > 0)
                                  Positioned(
                                    right: 6,
                                    top: 6,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 5,
                                        vertical: 2,
                                      ),
                                      decoration: const BoxDecoration(
                                        color: GolestanColors.warmGold,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        toPersianDigits('$unread'),
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          color: GolestanColors.darkGreen,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: GolestanColors.warmGold.withValues(
                                alpha: 0.35,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.wb_sunny_rounded,
                                color: GolestanColors.warmGold,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'خوش آمدید، ${appState.userName}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                MockData.slogan,
                                style: GolestanFonts.calligraphy(
                                  fontSize: 12.5,
                                  color: GolestanColors.warmGold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 22),
            children: [
              // اسلایدر بنر پویش‌ها
              SizedBox(
                height: 174,
                child: PageView.builder(
                  controller: _bannerController,
                  itemCount: MockData.homeSliderBanners.length,
                  onPageChanged: (index) {
                    setState(() => _currentSlide = index);
                  },
                  itemBuilder: (context, index) {
                    final banner = MockData.homeSliderBanners[index];
                    final gradients = [
                      const [
                        Color(0xFF0A5424),
                        Color(0xFF1A8E45),
                        Color(0xFFE7BD47),
                      ],
                      const [
                        Color(0xFF0E6730),
                        Color(0xFF28894B),
                        Color(0xFF56AD6E),
                      ],
                      const [
                        Color(0xFF125B7E),
                        Color(0xFF1B8363),
                        Color(0xFF53AD6D),
                      ],
                      const [
                        Color(0xFF144E6B),
                        Color(0xFF1B8659),
                        Color(0xFFD5A938),
                      ],
                    ];
                    final icons = [
                      Icons.restaurant_rounded,
                      Icons.volunteer_activism_rounded,
                      Icons.medical_services_rounded,
                      Icons.security_rounded,
                    ];

                    return GestureDetector(
                      onTap: () => _handleBannerTap(context, index),
                      child: VisualHeroBanner(
                        title: banner['title']!,
                        subtitle: banner['subtitle']!,
                        badgeText: banner['badge'],
                        icon: icons[index],
                        gradientColors: gradients[index],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              // نقطه‌های نشانگر اسلایدر
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  MockData.homeSliderBanners.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3.5),
                    width: _currentSlide == index ? 24 : 8,
                    height: 7,
                    decoration: BoxDecoration(
                      color: _currentSlide == index
                          ? GolestanColors.primaryGreen
                          : GolestanColors.borderLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // نوار خلاصه آمار مشارکت و فعالیت‌ها
              Row(
                children: [
                  Expanded(
                    child: _QuickStatCard(
                      label: 'مجموع مشارکت‌ها',
                      value: formatToman(appState.totalDonatedAmount),
                      icon: Icons.favorite_rounded,
                      color: GolestanColors.primaryGreen,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const SadaqahScreen(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _QuickStatCard(
                      label: 'فعالیت‌های جهادی',
                      value:
                          '${toPersianDigits('${MockData.activities.length}')} برنامه فعال',
                      icon: Icons.event_available_rounded,
                      color: const Color(0xFFD08B17),
                      onTap: () => widget.onSelectTab(3),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              GolestanSectionHeader(
                title: 'خدمات و بخش‌های اصلی',
                actionLabel: 'مشاهده برنامه‌ها',
                onActionTap: () => widget.onSelectTab(2),
              ),
              const SizedBox(height: 12),
              // شبکه ۶ کارت اصلی با آیکون گرادیانتی و سایه ملایم
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.9,
                children: [
                  _HomeMenuTile(
                    title: 'اخبار مجموعه',
                    icon: Icons.newspaper_rounded,
                    gradientColors: const [
                      Color(0xFF127A38),
                      Color(0xFF28A456),
                    ],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const NewsScreen()),
                    ),
                  ),
                  _HomeMenuTile(
                    title: 'صدقه اول ماه',
                    icon: Icons.account_balance_wallet_rounded,
                    gradientColors: const [
                      Color(0xFF0E6C34),
                      Color(0xFF22944D),
                    ],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SadaqahScreen()),
                    ),
                  ),
                  _HomeMenuTile(
                    title: 'مشارکت در امور خیر',
                    icon: Icons.handshake_rounded,
                    gradientColors: const [
                      Color(0xFF1D7E4B),
                      Color(0xFF39A86A),
                    ],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SadaqahScreen()),
                    ),
                  ),
                  _HomeMenuTile(
                    title: 'گلستان غدیر',
                    icon: Icons.local_florist_rounded,
                    gradientColors: const [
                      Color(0xFFC96E18),
                      Color(0xFFE79734),
                    ],
                    onTap: () => widget.onSelectTab(3),
                  ),
                  _HomeMenuTile(
                    title: 'اطعام غدیر',
                    icon: Icons.restaurant_rounded,
                    gradientColors: const [
                      Color(0xFF14743A),
                      Color(0xFF2EA15B),
                    ],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const EtamScreen()),
                    ),
                  ),
                  _HomeMenuTile(
                    title: 'سواد رسانه‌ای',
                    icon: Icons.shield_rounded,
                    gradientColors: const [
                      Color(0xFF166990),
                      Color(0xFF2E93BE),
                    ],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const MediaLiteracyScreen(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // کارت کلام معنوی با فونت گلزار و امیری
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: GolestanColors.creamGold,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: GolestanColors.gold.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: GolestanColors.gold.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.auto_awesome_rounded,
                        color: Color(0xFFB38612),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '«بهترین مردم کسی است که به مردم سود بیشتری برساند»',
                            style: GolestanFonts.calligraphy(
                              fontSize: 14.5,
                              color: GolestanColors.deepEmerald,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'نهج‌الفصاحه — پویش خدمت‌رسانی غدیریون',
                            style: GolestanFonts.naskh(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: GolestanColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // کارت سبز پایین صفحه: همراهی شما گامی برای خدمت بیشتر
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SadaqahScreen()),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [
                        GolestanColors.deepEmerald,
                        GolestanColors.primaryGreen,
                        GolestanColors.lightGreen,
                      ],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                    border: Border.all(
                      color: GolestanColors.warmGold.withValues(alpha: 0.45),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: GolestanColors.primaryGreen.withValues(
                          alpha: 0.28,
                        ),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      children: [
                        const Positioned.fill(
                          child: CustomPaint(
                            painter: IslamicPatternPainter(
                              opacity: 0.08,
                              spacing: 34,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 18,
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(11),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.16),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: GolestanColors.warmGold.withValues(
                                      alpha: 0.6,
                                    ),
                                  ),
                                ),
                                child: const Icon(
                                  Icons.volunteer_activism_rounded,
                                  color: GolestanColors.warmGold,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'همراهی شما',
                                      style: GolestanFonts.display(
                                        fontSize: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'گامی برای خدمت بیشتر به نیازمندان',
                                      style: GolestanFonts.calligraphy(
                                        fontSize: 14,
                                        color: GolestanColors.warmGold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: Colors.white70,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _handleBannerTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const EtamScreen()),
        );
      case 1:
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const SadaqahScreen()),
        );
      case 2:
        widget.onSelectTab(3);
      case 3:
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const MediaLiteracyScreen()),
        );
    }
  }
}

class _QuickStatCard extends StatelessWidget {
  const _QuickStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 1.5,
      shadowColor: color.withValues(alpha: 0.14),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: GolestanColors.borderLight, width: 0.8),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: GolestanColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: GolestanColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeMenuTile extends StatelessWidget {
  const _HomeMenuTile({
    required this.title,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      elevation: 2,
      shadowColor: gradientColors.first.withValues(alpha: 0.16),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: GolestanColors.borderLight, width: 0.8),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradientColors,
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: gradientColors.first.withValues(alpha: 0.28),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 25),
              ),
              const SizedBox(height: 9),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: GolestanColors.textPrimary,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
