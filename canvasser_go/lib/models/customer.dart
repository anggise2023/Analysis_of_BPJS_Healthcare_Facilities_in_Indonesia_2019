import 'package:cloud_firestore/cloud_firestore.dart';

class Customer {
  final String id;
  final String name;
  final String address;
  final String status; // 'Belum dikunjungi', 'Sudah dikunjungi', 'Berminat', 'Tidak berminat'
  final DateTime createdAt;

  Customer({
    required this.id,
    required this.name,
    required this.address,
    required this.status,
    required this.createdAt,
  });

  // Convert Customer to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Create Customer from Firestore document
  factory Customer.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Customer(
      id: doc.id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      status: data['status'] ?? 'Belum dikunjungi',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  // Create a copy with updated fields
  Customer copyWith({
    String? id,
    String? name,
    String? address,
    String? status,
    DateTime? createdAt,
  }) {
    return Customer(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
