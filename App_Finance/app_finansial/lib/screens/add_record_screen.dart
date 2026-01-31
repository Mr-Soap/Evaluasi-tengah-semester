import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/daily_finance.dart';
import '../widgets/app_background.dart';


class AddRecordScreen extends StatefulWidget {
  final Function(DailyFinance) onSave;
  final int currentSaldo;

  const AddRecordScreen({
    super.key,
    required this.currentSaldo,
    required this.onSave,
  });

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  // ignore: prefer_final_fields
  DateTime _date = DateTime.now();

  final _saldoAwalCtrl = TextEditingController();
  final _pemasukanCtrl = TextEditingController();
  final _kebutuhanCtrl = TextEditingController();
  final _jajanCtrl = TextEditingController();
  final _daruratCtrl = TextEditingController();

  bool get isFirstRecord => widget.currentSaldo == 0;

  @override
  void dispose() {
    _saldoAwalCtrl.dispose();
    _pemasukanCtrl.dispose();
    _kebutuhanCtrl.dispose();
    _jajanCtrl.dispose();
    _daruratCtrl.dispose();
    super.dispose();
  }

  String _dayName(DateTime d) {
    return DateFormat.E('id').format(d);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    int saldoAwal = isFirstRecord
        ? int.tryParse(_saldoAwalCtrl.text.replaceAll('.', '')) ?? 0
        : widget.currentSaldo;

    int pemasukan =
        int.tryParse(_pemasukanCtrl.text.replaceAll('.', '')) ?? 0;
    int kebutuhan =
        int.tryParse(_kebutuhanCtrl.text.replaceAll('.', '')) ?? 0;
    int jajan =
        int.tryParse(_jajanCtrl.text.replaceAll('.', '')) ?? 0;
    int darurat =
        int.tryParse(_daruratCtrl.text.replaceAll('.', '')) ?? 0;

    int saldoAkhir =
        saldoAwal + pemasukan - (kebutuhan + jajan + darurat);

    final item = DailyFinance(
      date: _date,
      day: _dayName(_date),
      saldoAwal: saldoAwal,
      pemasukan: pemasukan,
      kebutuhan: kebutuhan,
      jajan: jajan,
      darurat: darurat,
      saldoAkhir: saldoAkhir,
    );

    widget.onSave(item);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        appBar: AppBar(title: const Text('Tambah Catatan')),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                if (isFirstRecord)
                  TextFormField(
                    controller: _saldoAwalCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: 'Saldo Awal (Rp)'),
                  ),

                TextFormField(
                  controller: _pemasukanCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Pemasukan (Rp)'),
                ),

                TextFormField(
                  controller: _kebutuhanCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Kebutuhan (Rp)'),
                ),

                TextFormField(
                  controller: _jajanCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Jajan (Rp)'),
                ),

                TextFormField(
                  controller: _daruratCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Darurat (Rp)'),
                ),

                const SizedBox(height: 16),
                ElevatedButton(onPressed: _save, child: const Text('Simpan')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}