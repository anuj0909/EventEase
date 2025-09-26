import 'package:flutter/material.dart';
import '../Controller/api_service.dart';

class BookingDetailsPage extends StatelessWidget {
  final Map<String, dynamic> booking;
  final String token;

  const BookingDetailsPage({
    super.key,
    required this.booking,
    required this.token,
  });

  @override
  Widget build(BuildContext context) {
    final event = booking['event'];
    final eventDate = DateTime.parse(event['date']);

    // Check if event has started
    final canCancel = DateTime.now().isBefore(eventDate);

    return Scaffold(
      appBar: AppBar(title: const Text("Booking Details")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Event: ${event['title']}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Date: ${event['date']}"),
            Text("Location: ${event['location']}"),
            Text("Description: ${event['description']}"),
            Text("Capacity: ${event['capacity']}"),
            const SizedBox(height: 16),
            Text("Booking ID: ${booking['booking_id']}"),
            Text("Booked on: ${booking['timestamp']}"),
            const SizedBox(height: 24),

            // ✅ Cancel Button
            if (canCancel)
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    try {
                      await ApiService.cancelBooking(
                        booking['booking_id'],
                        token,
                      );

                      // Show success
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Booking cancelled successfully"),
                        ),
                      );

                      // Go back to previous page
                      Navigator.pop(context, true);
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Failed to cancel booking: $e")),
                      );
                    }
                  },
                  child: const Text("Cancel Booking"),
                ),
              ),
            if (!canCancel)
              const Center(
                child: Text("Event already started. Cannot cancel booking."),
              ),
          ],
        ),
      ),
    );
  }
}
