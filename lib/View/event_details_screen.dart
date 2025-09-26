import 'package:flutter/material.dart';
import '../Controller/api_service.dart';

class EventDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> event;
  final String token;

  const EventDetailsScreen({
    super.key,
    required this.event,
    required this.token,
  });

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  bool isBooking = false;
  bool hasBooked = false;

  void bookEvent() async {
    if (hasBooked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You already booked this event!")),
      );
      return;
    }

    setState(() => isBooking = true);

    final success = await ApiService.bookEvent(
      token: widget.token,
      eventId: widget.event['id'],
    );

    setState(() {
      isBooking = false;
      if (success) hasBooked = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? "🎉 Event booked successfully!"
              : "❌ Booking failed. Try again.",
        ),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Event Details"),
        backgroundColor: Colors.redAccent,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event banner
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                event['imageUrl'] ??
                    'https://media.istockphoto.com/id/479977238/photo/table-setting-for-an-event-party-or-wedding-reception.jpg?s=612x612&w=0&k=20&c=yIKLzW7wMydqmuItTTtUGS5cYTmrRGy0rXk81AltdTA=',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // Event Title
            Text(
              event['title'] ?? "Untitled Event",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 16),

            // Event Info Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _infoCard(Icons.location_on, event['location'] ?? "Unknown"),
                _infoCard(Icons.calendar_today, event['date'] ?? "N/A"),
                _infoCard(
                  Icons.people,
                  "Capacity: ${event['capacity'] ?? "N/A"}",
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Description
            Text(
              event['description'] ?? "No description available.",
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 40),

            // Book Button
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: hasBooked ? Colors.grey : Colors.redAccent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                  shadowColor: Colors.redAccent.withOpacity(0.5),
                ),
                onPressed: isBooking ? null : bookEvent,
                child:
                    isBooking
                        ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                        : Text(
                          hasBooked ? "Booked ✅" : "Book Now",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to create info cards
  Widget _infoCard(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.redAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.redAccent, size: 18),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
