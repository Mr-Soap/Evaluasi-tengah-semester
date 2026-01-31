import 'package:flutter/material.dart';
import '../models/daily_finance.dart';
import 'package:intl/intl.dart';
import '../widgets/app_background.dart';

class FinanceCard extends StatelessWidget {
  final DailyFinance item;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const FinanceCard({
    super.key,
    required this.item,
    this.isSelected = false,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final dateLabel = DateFormat('yyyy-MM-dd').format(item.date);

    // Debug visual: show a thin border so we can see the hit area in the emulator
    return AppBackground(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // DEBUG
            // ignore: avoid_print
            print('InkWell onTap for ${item.date}'); 
            if (onTap != null) onTap!();
          },
          onLongPress: () {
            // DEBUG
            // ignore: avoid_print
            print('InkWell onLongPress for ${item.date}');
            if (onLongPress != null) onLongPress!();
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: isSelected ? Colors.blue.withOpacity(0.15) : Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? Colors.blue : Theme.of(context).colorScheme.primary,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('$dateLabel • ${item.day}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('Saldo: Rp ${item.saldoAkhir}',
                        style: const TextStyle(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    Text('Pemasukan: Rp ${item.pemasukan}'),
                    Text('Pengeluaran: Rp ${item.totalPengeluaran}'),
                    Text('Sisa: Rp ${item.sisa}'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
