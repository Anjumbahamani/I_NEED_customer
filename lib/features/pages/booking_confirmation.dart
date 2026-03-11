import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/live_tracking.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  static const bg = Color(0xFFF7F8FA);
  static const card = Colors.white;
  static const primary = Color(0xFF145CFF);
  static const border = Color(0xFFE5E7EB);
  static const textGrey = Color(0xFF6B7280);
  static const success = Color(0xFF22C55E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Booking Confirmation",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w800,
            fontSize: 14,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
        child: Column(
          children: [
            const SizedBox(height: 6),

            // Success ring
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: success.withOpacity(0.14),
              ),
              child: Center(
                child: Container(
                  height: 92,
                  width: 92,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: success,
                  ),
                  child: const Icon(Icons.check, size: 42, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Text(
              "Booking Confirmed!",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            const Text(
              "Booking ID: IUC-88291",
              style: TextStyle(
                color: textGrey,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 14),

            // Status chip
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: success.withOpacity(0.14),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.autorenew, color: success, size: 18),
                  SizedBox(width: 8),
                  Text(
                    "Assigning a professional...",
                    style: TextStyle(
                      color: success,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Service Summary card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Service Summary",
                          style: TextStyle(
                            color: textGrey,
                            fontWeight: FontWeight.w800,
                            fontSize: 11,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Full Home Deep Cleaning",
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              size: 16,
                              color: textGrey,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Tue, Oct 24 • 10:00 AM",
                              style: TextStyle(
                                color: textGrey,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      "https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=400",
                      height: 74,
                      width: 74,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Track Service button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LiveTrackingScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Track Service",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            TextButton(
              onPressed: () =>
                  Navigator.popUntil(context, (route) => route.isFirst),
              child: const Text(
                "Go to Home",
                style: TextStyle(color: textGrey, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
