import '../models/appointment.dart';

class AppointmentService {
  static List<Appointment> _appointments = [];

  static void addAppointment(Appointment appointment) {
    _appointments.add(appointment);
  }

  static List<Appointment> getAppointments() {
    return _appointments;
  }
}
