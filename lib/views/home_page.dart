import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/trip.dart';
import '../viewmodels/trip_view_model.dart';
import 'add_trip_page.dart';
import 'trip_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final TripViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = TripViewModel();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  Future<void> _goToAddTripPage() async {
    
    final Trip? newTrip = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTripPage()),
    );

    if (newTrip == null) return;

    await _vm.add(newTrip);
  }

  void _openTripDetail(Trip trip) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TripDetailPage(trip: trip)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD1BFA9),
        centerTitle: true,
        title: const Text(
          'Trips',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
            color: Color(0xFF5D4037),
          ),
        ),
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout, color: Color(0xFF5D4037)),
            onPressed: () async {
              
              await _vm.logout();
            },
          ),
        ],
      ),

      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _vm.tripsStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.map_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('No trips added yet', style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final trip = _vm.tripFromDoc(doc.data());

              return Dismissible(
                key: ValueKey(doc.id),
                direction: DismissDirection.horizontal,

               
                confirmDismiss: (direction) async {
                  if (direction == DismissDirection.endToStart) {
                    // delete
                    return true;
                  }

                  if (direction == DismissDirection.startToEnd) {
                    // edit
                    final Trip? updatedTrip = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddTripPage(existingTrip: trip),
                      ),
                    );

                    if (updatedTrip != null) {
                      await _vm.update(doc.id, updatedTrip);
                    }

                    return false; 
                  }

                  return false;
                },

                background: Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7FB69D),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: const Icon(Icons.edit, color: Colors.white),
                ),

                secondaryBackground: Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFC94C4C),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),

                onDismissed: (direction) async {
                  if (direction == DismissDirection.endToStart) {
                    await _vm.remove(doc.id);
                  }
                },

                child: Card(
                  color: const Color(0xFFE3E0DA),
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    title: Text(
                      trip.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xFF4A3B2F),
                      ),
                    ),
                    subtitle: Text(
                      '${trip.startDate}  -  ${trip.endDate}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6D5C4B),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFFB7A895),
                    ),
                    onTap: () => _openTripDetail(trip),
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF9DB8A0),
        onPressed: _goToAddTripPage,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
