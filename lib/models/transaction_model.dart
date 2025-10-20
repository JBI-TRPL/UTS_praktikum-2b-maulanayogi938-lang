// lib/models/transaction_model.dart

// Model Transaction Anda
class Transaction {
  final int? id;
  final int totalAmount;
  final DateTime transactionDate;

  Transaction(
      {this.id, required this.totalAmount, required this.transactionDate});

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'],
      totalAmount: map['totalAmount'],
      transactionDate: DateTime.parse(map['transactionDate']),
    );
  }
}

// Model TransactionDetail (Anda bisa abaikan ini untuk daftar utama)
class TransactionDetail {
  final String productName;
  final int quantity;
  final int priceAtTransaction;

  TransactionDetail(
      {required this.productName,
      required this.quantity,
      required this.priceAtTransaction});

  factory TransactionDetail.fromMap(Map<String, dynamic> map) {
    return TransactionDetail(
      productName: map['name'],
      quantity: map['quantity'],
      priceAtTransaction: map['priceAtTransaction'],
    );
  }
}

// Model untuk menampung seluruh respons API
class PaginatedResponse {
  final List<Transaction> transactions;
  final int totalPages;

  PaginatedResponse({
    required this.transactions,
    required this.totalPages,
  });

  // Factory untuk mem-parsing JSON dari API
  factory PaginatedResponse.fromJson(Map<String, dynamic> json) {
    // Pastikan key 'data' sesuai dengan API Anda
    final List<Transaction> transactionList = (json['data'] as List)
        .map((item) => Transaction.fromMap(item))
        .toList();

    return PaginatedResponse(
      // Pastikan key 'total_pages' sesuai dengan API Anda
      totalPages: json['total_pages'] as int,
      transactions: transactionList,
    );
  }
}
