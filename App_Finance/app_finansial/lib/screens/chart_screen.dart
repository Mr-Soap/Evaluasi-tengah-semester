import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/daily_finance.dart';
import '../services/db_helper.dart';
import '../services/chart_helper.dart';
import '../widgets/app_background.dart';

class ChartScreen extends StatefulWidget {
  const ChartScreen({super.key});

  @override
  State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {
  List<DailyFinance> items = [];

  String mode = "Mingguan";
  int weekOffset = 0;  // 0 = minggu ini, -1 = minggu lalu
  int monthOffset = 0; // 0 = bulan ini, -1 = bulan lalu

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    items = await DbHelper.instance.fetchAll();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Map<String, num> grouped;

    if (mode == "Mingguan") {
      grouped = ChartHelper.groupWeek(items, weekOffset);
    } else {
      grouped = ChartHelper.groupMonth(items, monthOffset);
    }

    final keys = grouped.keys.toList();
    final values = keys.map((k) => grouped[k]!.toDouble()).toList();

    double maxY = values.isEmpty ? 10000 : values.reduce((a, b) => a > b ? a : b);
    maxY += maxY * 0.3;

    return AppBackground(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Grafik Pengeluaran"),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          foregroundColor: Theme.of(context).colorScheme.primary,
        ),
  
        body: Column(
          children: [
            const SizedBox(height: 16),
  
            /// FILTER MODE
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                filterButton("Mingguan"),
                const SizedBox(width: 10),
                filterButton("Bulanan"),
              ],
            ),
  
            if (mode == "Mingguan") ...[
              const SizedBox(height: 10),
              weekSelector()
            ],
  
            if (mode == "Bulanan") ...[
              const SizedBox(height: 10),
              monthSelector()
            ],
  
            const SizedBox(height: 10),
  
            Expanded(
              child: values.isEmpty
                  ? const Center(child: Text("Belum ada data"))
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: 700,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: LineChart(
                            LineChartData(
                              minX: 0,
                              maxX: (values.length - 1).toDouble(),
                              minY: 0,
                              maxY: maxY,
  
                              gridData: FlGridData(show: true, drawVerticalLine: false),
  
                              titlesData: FlTitlesData(
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 45,
                                    getTitlesWidget: (value, _) => Text(
                                      value.toInt().toString(),
                                      style: const TextStyle(fontSize: 11),
                                    ),
                                  ),
                                ),
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 1,
                                    getTitlesWidget: (value, _) {
                                      int i = value.toInt();
                                      if (i < 0 || i >= keys.length) return const SizedBox();
                                      return Text(keys[i], style: const TextStyle(fontSize: 11));
                                    },
                                  ),
                                ),
                              ),
  
                              lineBarsData: [
                                LineChartBarData(
                                  isCurved: true,
                                  barWidth: 3,
                                  color: Theme.of(context).colorScheme.primary,
                                  belowBarData: BarAreaData(
                                    show: true,
                                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                                  ),
                                  dotData: FlDotData(show: true),
                                  spots: List.generate(
                                    values.length,
                                    (i) => FlSpot(i.toDouble(), values[i]),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget filterButton(String label) {
    final active = (label == mode);

    return GestureDetector(
      onTap: () => setState(() => mode = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: active ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label.toUpperCase(),
          style: TextStyle(
            color: active ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget weekSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        selectorButton("← Minggu Lalu", () {
          setState(() => weekOffset--);
        }),
        const SizedBox(width: 10),
        selectorButton("Minggu Ini →", () {
          if (weekOffset < 0) setState(() => weekOffset++);
        }),
      ],
    );
  }

  Widget monthSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        selectorButton("← Bulan Lalu", () {
          setState(() => monthOffset--);
        }),
        const SizedBox(width: 10),
        selectorButton("Bulan Ini →", () {
          if (monthOffset < 0) setState(() => monthOffset++);
        }),
      ],
    );
  }

  Widget selectorButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}