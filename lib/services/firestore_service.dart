import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/temple_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<Temple>> fetchTemples() async {
    try {
      final QuerySnapshot snapshot = await _db.collection('temples').get();
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        // Ensure ID is set from doc ID if not in data, but model has ID.
        // Assuming data contains all fields including 'id' as per user spec.
        return Temple.fromJson(data);
      }).toList();
    } catch (e) {
      // Log error or rethrow
      throw Exception('Failed to fetch temples: $e');
    }
  }
}
