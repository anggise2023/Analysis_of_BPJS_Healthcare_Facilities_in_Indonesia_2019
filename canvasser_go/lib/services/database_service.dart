import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer.dart';
import '../models/visit.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String userId;

  DatabaseService({required this.userId});

  // Customer Collection Reference
  CollectionReference get _customersCollection =>
      _firestore.collection('users').doc(userId).collection('customers');

  // Visit Collection Reference
  CollectionReference get _visitsCollection =>
      _firestore.collection('users').doc(userId).collection('visits');

  // ==================== CUSTOMER OPERATIONS ====================

  // Add new customer
  Future<String> addCustomer(Customer customer) async {
    try {
      DocumentReference docRef = await _customersCollection.add(customer.toMap());
      return docRef.id;
    } catch (e) {
      throw 'Gagal menambahkan pelanggan: $e';
    }
  }

  // Update customer
  Future<void> updateCustomer(Customer customer) async {
    try {
      await _customersCollection.doc(customer.id).update(customer.toMap());
    } catch (e) {
      throw 'Gagal mengupdate pelanggan: $e';
    }
  }

  // Delete customer
  Future<void> deleteCustomer(String customerId) async {
    try {
      await _customersCollection.doc(customerId).delete();
    } catch (e) {
      throw 'Gagal menghapus pelanggan: $e';
    }
  }

  // Get all customers as stream
  Stream<List<Customer>> getCustomers() {
    return _customersCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Customer.fromFirestore(doc)).toList();
    });
  }

  // Get single customer
  Future<Customer?> getCustomer(String customerId) async {
    try {
      DocumentSnapshot doc = await _customersCollection.doc(customerId).get();
      if (doc.exists) {
        return Customer.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw 'Gagal mengambil data pelanggan: $e';
    }
  }

  // ==================== VISIT OPERATIONS ====================

  // Add new visit
  Future<String> addVisit(Visit visit) async {
    try {
      DocumentReference docRef = await _visitsCollection.add(visit.toMap());
      
      // Update customer status to 'Sudah dikunjungi'
      await _customersCollection.doc(visit.customerId).update({
        'status': 'Sudah dikunjungi',
      });
      
      return docRef.id;
    } catch (e) {
      throw 'Gagal menambahkan kunjungan: $e';
    }
  }

  // Get all visits as stream
  Stream<List<Visit>> getVisits() {
    return _visitsCollection
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Visit.fromFirestore(doc)).toList();
    });
  }

  // Get visits for specific customer
  Stream<List<Visit>> getVisitsByCustomer(String customerId) {
    return _visitsCollection
        .where('customerId', isEqualTo: customerId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Visit.fromFirestore(doc)).toList();
    });
  }

  // Get visit count for today
  Future<int> getTodayVisitCount() async {
    try {
      DateTime now = DateTime.now();
      DateTime startOfDay = DateTime(now.year, now.month, now.day);
      DateTime endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

      QuerySnapshot snapshot = await _visitsCollection
          .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('timestamp', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
          .get();

      return snapshot.docs.length;
    } catch (e) {
      return 0;
    }
  }
}
