class DailyFinance {
  int? id;
  DateTime date;
  String day;
  int saldoAwal;
  int pemasukan;
  int kebutuhan;
  int jajan;
  int darurat;
  int saldoAkhir;

  DailyFinance({
    this.id,
    required this.date,
    required this.day,
    required this.saldoAwal,
    required this.pemasukan,
    required this.kebutuhan,
    required this.jajan,
    required this.darurat,
    required this.saldoAkhir,
  });

  // Total pengeluaran + Sisa

  int get totalPengeluaran => kebutuhan + jajan + darurat;
  int get sisa => pemasukan - totalPengeluaran;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'day': day,
      'saldoAwal': saldoAwal,
      'pemasukan': pemasukan,
      'kebutuhan': kebutuhan,
      'jajan': jajan,
      'darurat': darurat,
      'saldoAkhir': saldoAkhir,
    };
  }

  factory DailyFinance.fromMap(Map<String, dynamic> map) {
    return DailyFinance(
      id: map['id'],
      date: DateTime.parse(map['date']),
      day: map['day'],
      saldoAwal: map['saldoAwal'],
      pemasukan: map['pemasukan'],
      kebutuhan: map['kebutuhan'],
      jajan: map['jajan'],
      darurat: map['darurat'],
      saldoAkhir: map['saldoAkhir'],
    );
  }

  DailyFinance copyWith({int? id}) {
    return DailyFinance(
      id: id ?? this.id,
      date: date,
      day: day,
      saldoAwal: saldoAwal,
      pemasukan: pemasukan,
      kebutuhan: kebutuhan,
      jajan: jajan,
      darurat: darurat,
      saldoAkhir: saldoAkhir,
    );
  }
}
