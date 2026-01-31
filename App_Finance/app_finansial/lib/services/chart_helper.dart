import '../models/daily_finance.dart';
import 'package:intl/intl.dart';

class ChartHelper {

  /// -----------------------------------
  /// MINGGUAN (Minggu ini, minggu lalu)
  /// offset = 0 → minggu ini
  /// offset = -1 → minggu lalu
  /// -----------------------------------
  static Map<String, int> groupWeek(List<DailyFinance> items, int offset) {
    DateTime now = DateTime.now();
    now = now.add(Duration(days: 7 * offset));

    int weekday = now.weekday;
    DateTime start = now.subtract(Duration(days: weekday - 1));
    DateTime end = start.add(const Duration(days: 6));

    final result = {
      "Sen": 0, "Sel": 0, "Rab": 0, "Kam": 0,
      "Jum": 0, "Sab": 0, "Min": 0,
    };

    for (var item in items) {
      if (item.date.isAfter(start.subtract(const Duration(days: 1))) &&
          item.date.isBefore(end.add(const Duration(days: 1)))) {

        String key = DateFormat.E('id_ID').format(item.date).replaceAll('.', '');
        if (result.containsKey(key)) {
          result[key] = result[key]! + item.totalPengeluaran;
        }
      }
    }

    return result;
  }

  /// -----------------------------------
  /// BULANAN (4 minggu dalam sebulan)
  /// offset = 0 → bulan ini
  /// offset = -1 → bulan lalu
  /// -----------------------------------
  static Map<String, int> groupMonth(List<DailyFinance> items, int offset) {
    DateTime now = DateTime.now();
    now = DateTime(now.year, now.month + offset, 1);

    int year = now.year;
    int month = now.month;

    Map<String, int> result = {
      "M1": 0,
      "M2": 0,
      "M3": 0,
      "M4": 0,
    };

    for (var item in items) {
      if (item.date.year == year && item.date.month == month) {
        int week = ((item.date.day - 1) / 7).floor() + 1;
        String key = "M$week";
        result[key] = result[key]! + item.totalPengeluaran;
      }
    }

    return result;
  }
}
