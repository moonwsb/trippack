import 'package:flutter/material.dart';
import '../models/trip.dart';

/// Add/Edit Trip formunun state + validation + Trip üretimi burada.
/// UI sadece inputları doldurur ve VM'den "Trip üret" ister.
class TripFormViewModel extends ChangeNotifier {
  final titleController = TextEditingController();
  final notesController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();

  DateTime? startDate;
  DateTime? endDate;

  
  void loadFromExisting(Trip trip) {
    titleController.text = trip.title;
    notesController.text = trip.notes;
    startDateController.text = trip.startDate;
    endDateController.text = trip.endDate;

    
    startDate = DateTime.tryParse(trip.startDate);
    endDate = DateTime.tryParse(trip.endDate);
  }

  void setStartDate(DateTime d, String formatted) {
    startDate = d;
    startDateController.text = formatted;

    
    if (endDate != null && endDate!.isBefore(startDate!)) {
      endDate = startDate;
      endDateController.text = formatted;
    }

    notifyListeners();
  }

  void setEndDate(DateTime d, String formatted) {
    endDate = d;
    endDateController.text = formatted;
    notifyListeners();
  }

  
  String? validate() {
    final title = titleController.text.trim();
    if (title.isEmpty) return 'Title cannot be empty';

    if (startDate != null && endDate != null) {
      if (endDate!.isBefore(startDate!)) {
        return 'End date cannot be before start date';
      }
    }
    return null;
  }

 
  Trip buildTrip() {
    final title = titleController.text.trim();
    final notes = notesController.text.trim();
    final start = startDateController.text.trim();
    final end = endDateController.text.trim();

    return Trip(
      title: title,
      notes: notes,
      startDate: start.isEmpty ? 'Not specified' : start,
      endDate: end.isEmpty ? 'Not specified' : end,
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    notesController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    super.dispose();
  }
}
