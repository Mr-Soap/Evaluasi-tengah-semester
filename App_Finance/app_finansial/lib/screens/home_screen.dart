import 'package:flutter/material.dart';
import '../models/daily_finance.dart';
import '../widgets/finance_card.dart';
import '../services/db_helper.dart';
import '../widgets/app_background.dart';
import '../screens/settings_screen.dart';
import 'add_record_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<DailyFinance> _items = [];
  final List<int> _selectedIndexes = [];

  bool _isSelectionMode = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    final data = await DbHelper.instance.fetchAll();
    setState(() {
      _items
        ..clear()
        ..addAll(data);
    });
  }

  int get saldoSaatIni =>
      _items.isEmpty ? 0 : _items.first.saldoAkhir;

  Future<void> _deleteSelected() async {
    final indexes = List<int>.from(_selectedIndexes)
      ..sort((a, b) => b.compareTo(a));

    for (final idx in indexes) {
      final item = _items[idx];
      if (item.id != null) {
        await DbHelper.instance.delete(item.id!);
      }
      _items.removeAt(idx);
    }
    setState(() {
      _selectedIndexes.clear();
      _isSelectionMode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _isSelectionMode
                ? '${_selectedIndexes.length} dipilih'
                : 'Catatan Keuanganku',
          ),
          actions: [
            if (_isSelectionMode)
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: _deleteSelected,
              ),
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SettingsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).colorScheme.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Saldo Saat Ini'),
                  const SizedBox(height: 6),
                  Text(
                    'Rp $saldoSaatIni',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            //List Catatan

            Expanded(
              child: _items.isEmpty
                  ? const Center(
                      child: Text('Belum ada catatan'),
                    )
                  : ListView.builder(
                      itemCount: _items.length,
                      itemBuilder: (_, i) {
                        final item = _items[i];
                        final isSelected =
                            _selectedIndexes.contains(i);

                        return FinanceCard(
                          key: ValueKey(item.id ?? i),
                          item: item,
                          isSelected: isSelected,

                          // Fungsi Tombol

                          onLongPress: () {
                            setState(() {
                              _isSelectionMode = true;
                              if (!isSelected) {
                                _selectedIndexes.add(i);
                              }
                            });
                          },
                          onTap: () {
                            if (!_isSelectionMode) return;

                            setState(() {
                              if (isSelected) {
                                _selectedIndexes.remove(i);
                                if (_selectedIndexes.isEmpty) {
                                  _isSelectionMode = false;
                                }
                              } else {
                                _selectedIndexes.add(i);
                              }
                            });
                          },
                        );
                      },
                    ),
            ),
          ],
        ),

        // Floating Button

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddRecordScreen(
                  currentSaldo: saldoSaatIni,
                  onSave: (item) async {
                    final newItem =
                        await DbHelper.instance.insert(item);
                    setState(() {
                      _items.insert(0, newItem);
                    });
                  },
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
