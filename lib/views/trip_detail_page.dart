import 'package:flutter/material.dart';
import '../models/trip.dart';

class TripDetailPage extends StatelessWidget {
  final Trip trip;

  const TripDetailPage({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    final notes = trip.notes.trim();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD1BFA9), // diğer appbarlarla aynı
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Trip Details',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: Color(0xFF5D4037),
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF5D4037)), // back butonu rengi
      ),

     
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Trip title
            Text(
              trip.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4A3B2F),
              ),
            ),
            const SizedBox(height: 6),

            // Date range
            Text(
              '${trip.startDate}  -  ${trip.endDate}',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF7A6A5A),
              ),
            ),
            const SizedBox(height: 20),

            // Notes card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE3E0DA),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                notes.isEmpty ? 'No notes' : notes,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Color(0xFF4A3B2F),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
