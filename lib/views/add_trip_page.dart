import 'package:flutter/material.dart';
import '../models/trip.dart';

class AddTripPage extends StatefulWidget {
  final Trip? existingTrip; // 
  const AddTripPage({super.key, this.existingTrip});

  @override
  State<AddTripPage> createState() => _AddTripPageState();
}

class _AddTripPageState extends State<AddTripPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();

   
    final t = widget.existingTrip;
    if (t != null) {
      _titleController.text = t.title;
      _notesController.text = t.notes;
      _startDateController.text = t.startDate;
      _endDateController.text = t.endDate;

     
      _startDate = _parseDate(t.startDate);
      _endDate = _parseDate(t.endDate);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

 
  String _formatDate(DateTime date) {
    final y = date.year.toString();
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  
  DateTime? _parseDate(String raw) {
    final s = raw.trim();
    if (s.isEmpty || s.toLowerCase() == 'not specified') return null;


    final parts = s.split('-');
    if (parts.length != 3) return null;

    final y = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final d = int.tryParse(parts[2]);
    if (y == null || m == null || d == null) return null;

    return DateTime(y, m, d);
  }

  Future<void> _pickDate({required bool isStart}) async {
    final now = DateTime.now();

    
    final initial = isStart
        ? (_startDate ?? now)
        : (_endDate ?? _startDate ?? now);

   
    final first = isStart ? DateTime(2000) : (_startDate ?? DateTime(2000));

    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(first) ? first : initial,
      firstDate: first,
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    setState(() {
      if (isStart) {
        _startDate = picked;
        _startDateController.text = _formatDate(picked);

        // Start ileri alınırsa end daha geride kalmış olabilir → end'i temizle
        if (_endDate != null && _endDate!.isBefore(_startDate!)) {
          _endDate = null;
          _endDateController.text = '';
        }
      } else {
        _endDate = picked;
        _endDateController.text = _formatDate(picked);
      }
    });
  }

  void _saveTrip() {
    final title = _titleController.text.trim();
    final notes = _notesController.text.trim();

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Title cannot be empty')),
      );
      return;
    }

    
    if (_startDate != null && _endDate != null && _endDate!.isBefore(_startDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('End date cannot be before start date')),
      );
      return;
    }

    final trip = Trip(
      title: title,
      notes: notes,
      startDate: _startDate == null ? 'Not specified' : _formatDate(_startDate!),
      endDate: _endDate == null ? 'Not specified' : _formatDate(_endDate!),
    );

    Navigator.pop(context, trip);
  }

  InputDecoration _dec(String label) {
    return const InputDecoration(
      border: OutlineInputBorder(),
    ).copyWith(labelText: label);
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.existingTrip != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD1BFA9),
        centerTitle: true,
        title: Text(
          isEdit ? 'Edit Trip' : 'New Trip',
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
            color: Color(0xFFEEE4D9),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: _dec('Trip Title'),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _startDateController,
                    readOnly: true,
                    decoration: _dec('Start Date'),
                    onTap: () => _pickDate(isStart: true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _endDateController,
                    readOnly: true,
                    decoration: _dec('End Date'),
                    onTap: () => _pickDate(isStart: false),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Expanded(
              child: TextField(
                controller: _notesController,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: null,
                expands: true,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveTrip,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9DB8A0),
                  foregroundColor: Colors.white,
                ),
                child: Text(isEdit ? 'Save changes' : 'Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
