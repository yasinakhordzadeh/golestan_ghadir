import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'auth_screen.dart';

class SadaqahScreen extends StatefulWidget {
  const SadaqahScreen({super.key});

  @override
  State<SadaqahScreen> createState() => _SadaqahScreenState();
}

class _SadaqahScreenState extends State<SadaqahScreen> {
  int _selectedPreset = 100000;
  bool _isCustom = false;
  final TextEditingController _customAmountController = TextEditingController();

  @override
  void dispose() {
    _customAmountController.dispose();
    super.dispose();
  }

  int get _effectiveAmount {
    if (!_isCustom) return _selectedPreset;
    final digits = _customAmountController.text.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(digits) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const GolestanSubPageHeader(title: 'صدقه اول ماه'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                const VisualHeroBanner(
                  title: 'صدقه اول ماه',
                  subtitle: 'با نیت خیر، دل‌ها را شاد کنیم...',
                  badgeText: 'پویش ماهانه همدلی',
                  icon: Icons.volunteer_activism_rounded,
                  height: 170,
                  gradientColors: [
                    Color(0xFF0E6830),
                    Color(0xFF28964D),
                    Color(0xFFDAB648),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'هر ماه با صدقه خود، در مسیر خدمت‌رسانی به خانواده‌های نیازمند همراه ما باشید.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: GolestanColors.textPrimary,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        const Text(
                          'مبلغ مورد نظر را انتخاب کنید:',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: GolestanColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 2.8,
                          children: [
                            ...MockData.sadaqahPresets.map((amount) {
                              final selected =
                                  !_isCustom && _selectedPreset == amount;
                              return _AmountOptionButton(
                                label: formatToman(amount),
                                isSelected: selected,
                                onTap: () {
                                  setState(() {
                                    _isCustom = false;
                                    _selectedPreset = amount;
                                  });
                                },
                              );
                            }),
                            _AmountOptionButton(
                              label: 'سایر مبلغ',
                              isSelected: _isCustom,
                              onTap: () {
                                setState(() => _isCustom = true);
                              },
                            ),
                          ],
                        ),
                        if (_isCustom) ...[
                          const SizedBox(height: 12),
                          TextField(
                            controller: _customAmountController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'مبلغ دلخواه (تومان)',
                              hintText: 'مثلاً 150000',
                              prefixIcon: Icon(Icons.edit_rounded),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitDonation,
                    icon: const Icon(Icons.credit_card_rounded),
                    label: const Text('پرداخت و حمایت'),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: () => _showDonationReport(context),
                  icon: const Icon(Icons.bar_chart_rounded),
                  label: const Text(
                    'مشاهده گزارش کمک‌ها',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submitDonation() async {
    final ok = await ensureRegistered(
      context,
      actionTitle: 'پرداخت و حمایت مالی',
    );
    if (!ok || !mounted) return;
    final amount = _effectiveAmount;
    if (amount < 1000) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('لطفاً مبلغ معتبری (حداقل ۱٬۰۰۰ تومان) وارد کنید.'),
        ),
      );
      return;
    }
    final appState = AppStateScope.of(context);
    appState.addDonation(title: 'صدقه اول ماه', amount: amount);
    final latest = appState.donations.first;

    showGolestanSuccessDialog(
      context,
      title: 'مشارکت شما ثبت شد',
      message:
          'کمک خیرخواهانه شما به مبلغ ${formatToman(amount)} با موفقیت در سوابق ثبت گردید.',
      detail: 'کد پیگیری: ${latest.trackingCode}',
    );
  }

  void _showDonationReport(BuildContext context) {
    final appState = AppStateScope.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: GolestanColors.borderLight,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'گزارش کمک‌ها و مشارکت‌های شما',
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: GolestanColors.mintSurface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'مجموع مشارکت ثبت‌شده:',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: GolestanColors.darkGreen,
                    ),
                  ),
                  Text(
                    formatToman(appState.totalDonatedAmount),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: GolestanColors.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 280),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: appState.donations.length,
                separatorBuilder: (_, __) => const Divider(height: 12),
                itemBuilder: (_, index) {
                  final d = appState.donations[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const CircleAvatar(
                      backgroundColor: GolestanColors.mintSurface,
                      child: Icon(
                        Icons.check_rounded,
                        color: GolestanColors.primaryGreen,
                      ),
                    ),
                    title: Text(
                      d.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    subtitle: Text('${d.dateLabel} • کد: ${d.trackingCode}'),
                    trailing: Text(
                      formatToman(d.amount),
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: GolestanColors.darkGreen,
                        fontSize: 12.5,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountOptionButton extends StatelessWidget {
  const _AmountOptionButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? GolestanColors.primaryGreen : Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? GolestanColors.primaryGreen
                  : GolestanColors.borderLight,
              width: 1.2,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : GolestanColors.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}
