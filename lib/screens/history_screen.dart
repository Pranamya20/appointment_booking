import 'package:flutter/material.dart';
import '../services/appointment_service.dart';
import '../models/appointment.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<Appointment> appointments = AppointmentService.getAppointments();

    return Scaffold(
      appBar: AppBar(title: Text('Appointment History')),
      body: ListView.builder(
        itemCount: appointments.length,
        itemBuilder: (context, index) {
          final a = appointments[index];
          return ListTile(
            leading: Icon(Icons.event_available),
            title: Text(a.doctor),
            subtitle: Text(DateFormat('yyyy-MM-dd – hh:mm a').format(a.dateTime)),
          );
        },
      ),
    );
  }
}
