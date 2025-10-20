// lib/services/transaction_service.dart
import 'dart:async';
import 'dart:math';
import 'package:pos_app/models/transaction_model.dart';

class TransactionService {
  // 🚨 GANTI URL INI dengan URL API ASLI Anda!
  final String _baseUrl = 'https://api.yourcompany.com/transactions';

  // --- SIMULASI DATA ---
  final int _totalTransactions = 105; // Total 105 data (contoh > 10)
  // --------------------

  Future<PaginatedResponse> fetchTransactions(int page, int limit) async {
    // ⚠️ Jika Anda menggunakan API ASLI, ganti semua kode di bawah ini
    // dengan blok try-catch http.get() yang sesungguhnya.

    // Simulasi koneksi dan loading
    await Future.delayed(const Duration(milliseconds: 700));

    // Hitung total halaman yang mungkin (misalnya 105 data / 10 limit = 11 halaman)
    int totalPages = (_totalTransactions / limit).ceil();

    if (page > totalPages) {
      return PaginatedResponse(transactions: [], totalPages: totalPages);
    }

    // Generate data dummy
    int startIndex = (page - 1) * limit;
    int endIndex = min(startIndex + limit, _totalTransactions);
    int itemsInPage = endIndex - startIndex;

    List<Transaction> transactions = [];

    for (int i = 0; i < itemsInPage; i++) {
      int globalIndex = startIndex + i + 1;
      transactions.add(Transaction(
        id: globalIndex,
        totalAmount: 15000 + (globalIndex * 100),
        transactionDate: DateTime.now().subtract(Duration(days: globalIndex)),
      ));
    }

    return PaginatedResponse(
        transactions: transactions, totalPages: totalPages);
  }
}
