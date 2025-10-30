import 'package:cloud_firestore/cloud_firestore.dart';

class Visit {
  final String id;
  final String customerId;
  final String customerName;
  final String status; // 'Berminat', 'Tidak berminat', 'Perlu follow-up'
  final String notes;
  final DateTime timestamp;
  final double latitude;
  final double longitude;

  Visit({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.status,
    required this.notes,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
  });

  // Convert Visit to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'customerId': customerId,
      'customerName': customerName,
      'status': status,
      'notes': notes,
      'timestamp': Timestamp.fromDate(timestamp),
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // Create Visit from Firestore document
  factory Visit.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Visit(
      id: doc.id,
      customerId: data['customerId'] ?? '',
      customerName: data['customerName'] ?? '',
      status: data['status'] ?? '',
      notes: data['notes'] ?? '',
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      latitude: data['latitude']?.toDouble() ?? 0.0,
      longitude: data['longitude']?.toDouble() ?? 0.0,
    );
  }

  // Get formatted location string
  String get locationString => '${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)}';
}
