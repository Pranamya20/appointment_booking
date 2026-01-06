import 'package:flutter/material.dart';
import '../widgets/calendar_widget.dart';
import '../models/appointment.dart';
import '../services/appointment_service.dart';

class BookingScreen extends StatefulWidget {
  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _selectedDate;
  String selectedDoctor = "Dr. Smith";

  void _bookAppointment() {
    if (_selectedDate != null) {
      AppointmentService.addAppointment(
        Appointment(doctor: selectedDoctor, dateTime: _selectedDate!),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Appointment booked successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book Appointment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CalendarWidget(
              onDateSelected: (date) => _selectedDate = date,
            ),
            SizedBox(height: 20),
            DropdownButton<String>(
              value: selectedDoctor,
              items: ['Dr. Smith', 'Dr. John', 'Dr. Emma']
                  .map((doc) => DropdownMenuItem(value: doc, child: Text(doc)))
                  .toList(),
              onChanged: (value) => setState(() => selectedDoctor = value!),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _bookAppointment,
              child: Text('Confirm Booking'),
            ),
          ],
        ),
      ),
    );
  }
}
