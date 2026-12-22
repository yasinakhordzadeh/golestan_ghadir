import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'auth_screen.dart';

class ProgramsScreen extends StatelessWidget {
  const ProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);

    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [GolestanColors.darkGreen, GolestanColors.primaryGreen],
            ),
          ),
          child: const SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Text(
                'برنامه‌ها و زمان‌بندی‌ها',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(14),
            itemCount: appState.allPrograms.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final p = appState.allPrograms[index];
              final isJoined = appState.registeredWorkshops.contains(p.title);

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: p.isUpcoming
                                  ? GolestanColors.mintSurface
                                  : const Color(0xFFFFF4D6),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              p.type,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: p.isUpcoming
                                    ? GolestanColors.darkGreen
                                    : const Color(0xFF9C720D),
                              ),
                            ),
                          ),
                          const Spacer(),
                          if (p.isUpcoming)
                            const Text(
                              'پیش‌رو',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: GolestanColors.primaryGreen,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        p.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: GolestanColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.schedule_rounded,
                            size: 15,
                            color: GolestanColors.textSecondary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            p.dayAndTime,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: GolestanColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.place_rounded,
                            size: 15,
                            color: GolestanColors.textSecondary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              p.place,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: GolestanColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: isJoined
                              ? null
                              : () async {
                                  final ok = await ensureRegistered(
                                    context,
                                    actionTitle: 'ثبت‌نام در برنامه‌ها و کارگاه‌ها',
                                  );
                                  if (!ok || !context.mounted) return;
                                  appState.registerWorkshop(p.title);
                                  showGolestanSuccessDialog(
                                    context,
                                    title: 'اعلام آمادگی ثبت شد',
                                    message:
                                        'حضور شما برای برنامه «${p.title}» ثبت گردید.',
                                  );
                                },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: GolestanColors.primaryGreen,
                            side: const BorderSide(
                              color: GolestanColors.primaryGreen,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: Icon(
                            isJoined
                                ? Icons.check_circle_rounded
                                : Icons.event_available_rounded,
                          ),
                          label: Text(
                            isJoined
                                ? 'ثبت‌نام شده'
                                : 'اعلام آمادگی برای حضور',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
