// lib/screens/transaction_list_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pos_app/models/transaction_model.dart';
import 'package:pos_app/models/transaction_service.dart';

class TransactionListScreen extends StatefulWidget {
  const TransactionListScreen({super.key});

  @override
  State<TransactionListScreen> createState() => _TransactionListScreenState();
}

class _TransactionListScreenState extends State<TransactionListScreen> {
  // Inisiasi Service dan Controller
  final TransactionService _service = TransactionService();
  final ScrollController _scrollController = ScrollController();

  // --- Variabel Kunci Pagination ---
  List<Transaction> _transactions = [];
  int _currentPage = 1;
  final int _pageSize = 10; // Batas item per halaman
  bool _isLoading = false;
  bool _hasMore = true;
  int _totalPages = 1;
  // ----------------------------------

  @override
  void initState() {
    super.initState();
    _fetchTransactions(_currentPage);
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    // Cek jika sudah mencapai akhir list
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      // Jika tidak sedang loading dan masih ada halaman
      if (!_isLoading && _hasMore) {
        _currentPage++;
        _fetchTransactions(_currentPage);
      }
    }
  }

  Future<void> _fetchTransactions(int page) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await _service.fetchTransactions(page, _pageSize);

      setState(() {
        _transactions.addAll(response.transactions);
        _totalPages = response.totalPages;
        _isLoading = false;

        // Cek apakah halaman saat ini sudah sama dengan total halaman
        _hasMore = _currentPage < _totalPages;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasMore = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error memuat: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final formatter =
        NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Transaksi (Paginated)'),
      ),
      body: _transactions.isEmpty && _isLoading && _currentPage == 1
          ? const Center(child: CircularProgressIndicator()) // Loading Awal
          : ListView.builder(
              controller: _scrollController,
              // itemCount: total item + 1 (untuk slot loading/pesan akhir)
              itemCount: _transactions.length + 1,
              itemBuilder: (context, index) {
                // --- Slot Paling Bawah (Indeks Akhir) ---
                if (index == _transactions.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32.0),
                    child: Center(
                      child: _hasMore
                          ? const CircularProgressIndicator() // Sedang memuat
                          : const Text(
                              'Semua data sudah dimuat.'), // Akhir data
                    ),
                  );
                }
                // ------------------------------------------

                // Tampilan item transaksi
                final transaction = _transactions[index];

                return ListTile(
                  title: Text('ID #${transaction.id}'),
                  subtitle: Text(
                      'Total: ${formatter.format(transaction.totalAmount)}'),
                  trailing: Text(
                    DateFormat('dd MMM yyyy')
                        .format(transaction.transactionDate),
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                );
              },
            ),
    );
  }
}
