import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/mock_data.dart';
import '../services/remote_content_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'activities_screen.dart';
import 'contact_screen.dart';
import 'etam_screen.dart';
import 'home_screen.dart';
import 'media_literacy_screen.dart';
import 'news_screen.dart';
import 'profile_screen.dart';
import 'programs_screen.dart';
import 'sadaqah_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;
  bool _didInitialSync = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitialSync) {
      _didInitialSync = true;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted) return;
        final payload = await AppStateScope.of(context).syncFromGitHub();
        if (mounted && payload != null && payload.hasNewVersion) {
          _showUpdateDialog(context, payload);
        }
      });
    }
  }

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        onOpenDrawer: () => _scaffoldKey.currentState?.openDrawer(),
        onOpenNotifications: () => _openNotificationsSheet(context),
        onSelectTab: _selectTab,
      ),
      const ContactScreen(),
      const ProgramsScreen(),
      const ActivitiesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildDrawer(context),
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
          boxShadow: [
            BoxShadow(
              color: GolestanColors.darkGreen.withValues(alpha: 0.1),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
          child: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _selectTab,
            backgroundColor: Colors.white,
            elevation: 0,
            height: 68,
            indicatorColor: GolestanColors.mintSurface,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(
                  Icons.home_rounded,
                  color: GolestanColors.primaryGreen,
                ),
                label: 'خانه',
              ),
              NavigationDestination(
                icon: Icon(Icons.phone_in_talk_outlined),
                selectedIcon: Icon(
                  Icons.phone_in_talk_rounded,
                  color: GolestanColors.primaryGreen,
                ),
                label: 'ارتباط با ما',
              ),
              NavigationDestination(
                icon: Icon(Icons.calendar_month_outlined),
                selectedIcon: Icon(
                  Icons.calendar_month_rounded,
                  color: GolestanColors.primaryGreen,
                ),
                label: 'برنامه‌ها',
              ),
              NavigationDestination(
                icon: Icon(Icons.photo_library_outlined),
                selectedIcon: Icon(
                  Icons.photo_library_rounded,
                  color: GolestanColors.primaryGreen,
                ),
                label: 'فعالیت‌ها',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(
                  Icons.person_rounded,
                  color: GolestanColors.primaryGreen,
                ),
                label: 'پروفایل',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: GolestanColors.scaffoldBg,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  GolestanColors.deepEmerald,
                  GolestanColors.darkGreen,
                  GolestanColors.primaryGreen,
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Stack(
              children: [
                const Positioned.fill(
                  child: CustomPaint(
                    painter: IslamicPatternPainter(opacity: 0.08, spacing: 34),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: GolestanColors.warmGold.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                          child: const Icon(
                            Icons.mosque_rounded,
                            color: GolestanColors.warmGold,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          '${MockData.appTitle} ${MockData.appSubtitle}',
                          style: GolestanFonts.display(
                            fontSize: 22,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          MockData.slogan,
                          style: GolestanFonts.calligraphy(
                            fontSize: 14,
                            color: GolestanColors.warmGold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _DrawerMenuItem(
            icon: Icons.newspaper_rounded,
            color: GolestanColors.primaryGreen,
            title: 'اخبار و اطلاعیه‌ها',
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const NewsScreen()),
              );
            },
          ),
          _DrawerMenuItem(
            icon: Icons.account_balance_wallet_rounded,
            color: const Color(0xFF1A8442),
            title: 'صدقه اول ماه',
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SadaqahScreen()),
              );
            },
          ),
          _DrawerMenuItem(
            icon: Icons.restaurant_rounded,
            color: const Color(0xFFD97724),
            title: 'اطعام غدیر',
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EtamScreen()),
              );
            },
          ),
          _DrawerMenuItem(
            icon: Icons.security_rounded,
            color: const Color(0xFF1C759C),
            title: 'سواد رسانه‌ای',
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MediaLiteracyScreen()),
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: Divider(),
          ),
          _DrawerMenuItem(
            icon: Icons.system_update_rounded,
            color: GolestanColors.primaryGreen,
            title: 'بروزرسانی و همگام‌سازی گیت‌هاب',
            onTap: () async {
              Navigator.pop(context);
              await _manualSyncAndCheckUpdate(context);
            },
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            leading: const Icon(
              Icons.info_outline_rounded,
              color: GolestanColors.textSecondary,
            ),
            title: const Text(
              'درباره مجموعه',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            subtitle: Text(
              'نسخه ${toPersianDigits(RemoteContentService.currentVersion)}',
              style: const TextStyle(fontSize: 12),
            ),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _openNotificationsSheet(BuildContext context) {
    final appState = AppStateScope.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: GolestanColors.borderLight,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  'اعلان‌ها و پیام‌ها',
                  style: GolestanFonts.display(
                    fontSize: 19,
                    color: GolestanColors.textPrimary,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    appState.markAllNotificationsRead();
                  },
                  child: const Text('خوانده شد'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...appState.notifications.map(
              (n) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: n.isRead
                      ? GolestanColors.scaffoldBg
                      : GolestanColors.mintSurface,
                  child: Icon(
                    Icons.notifications_active_rounded,
                    color: n.isRead
                        ? GolestanColors.textSecondary
                        : GolestanColors.primaryGreen,
                  ),
                ),
                title: Text(
                  n.title,
                  style: TextStyle(
                    fontWeight: n.isRead ? FontWeight.w600 : FontWeight.w800,
                    fontSize: 13.5,
                  ),
                ),
                subtitle: Text(
                  n.body,
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: Text(
                  n.timeLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    color: GolestanColors.textSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _manualSyncAndCheckUpdate(BuildContext context) async {
    if (!RemoteContentService.isConfigured) {
      showGolestanSuccessDialog(
        context,
        title: 'آماده اتصال به گیت‌هاب',
        message:
            'فایل تنظیمات گیت‌هاب در پروژه آماده است. پس از قرار گرفتن پروژه در مخزن گیت‌هاب، بررسی نسخه جدید و دریافت اخبار آنلاین فعال می‌شود.',
      );
      return;
    }

    final payload = await AppStateScope.of(context).syncFromGitHub();
    if (!context.mounted) return;

    if (payload == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'اتصال به سرور گیت‌هاب برقرار نشد. اینترنت خود را بررسی کنید.',
          ),
        ),
      );
      return;
    }

    if (payload.hasNewVersion) {
      _showUpdateDialog(context, payload);
    } else {
      showGolestanSuccessDialog(
        context,
        title: 'برنامه بروز است',
        message:
            'شما از آخرین نسخه (${toPersianDigits(RemoteContentService.currentVersion)}) استفاده می‌کنید و محتوای آنلاین همگام‌سازی شد.',
      );
    }
  }

  void _showUpdateDialog(
    BuildContext context,
    RemoteContentPayload payload,
  ) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: Text(
          'نسخه جدید ${toPersianDigits(payload.latestVersion)} منتشر شد',
          style: GolestanFonts.display(
            fontSize: 20,
            color: GolestanColors.darkGreen,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (payload.updateNotes.isNotEmpty)
              Text(
                payload.updateNotes,
                style: const TextStyle(fontSize: 13.5, height: 1.6),
              ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: GolestanColors.mintSurface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SelectableText(
                payload.apkDownloadUrl.isNotEmpty
                    ? payload.apkDownloadUrl
                    : RemoteContentService.releasesPageUrl,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: GolestanColors.darkGreen,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('بعداً'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              final url = payload.apkDownloadUrl.isNotEmpty
                  ? payload.apkDownloadUrl
                  : RemoteContentService.releasesPageUrl;
              Clipboard.setData(ClipboardData(text: url));
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'لینک دانلود نسخه جدید کپی شد. در مرورگر باز کنید.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: const Text('کپی لینک دانلود'),
          ),
        ],
      ),
    );
  }
}

class _DrawerMenuItem extends StatelessWidget {
  const _DrawerMenuItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 2),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(icon, color: color, size: 21),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: GolestanColors.textPrimary,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: GolestanColors.textSecondary,
        size: 18,
      ),
      onTap: onTap,
    );
  }
}
