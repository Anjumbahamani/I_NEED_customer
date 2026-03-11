import 'package:flutter/material.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  static const Color bg = Color(0xFFF7F8FA);
  static const Color primary = Color(0xFF145CFF);
  static const Color textGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "My Bookings",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
              ),
              const SizedBox(height: 14),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TabBar(
                  labelColor: Colors.black,
                  unselectedLabelColor: textGrey,
                  indicatorColor: primary,
                  indicatorWeight: 2.4,
                  labelStyle: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: [
                    Tab(text: "Upcoming"),
                    Tab(text: "Past"),
                    Tab(text: "Cancelled"),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              Expanded(
                child: TabBarView(
                  children: [
                    _EmptyBookings(),
                    _EmptyBookings(),
                    _EmptyBookings(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyBookings extends StatelessWidget {
  const _EmptyBookings();

  static const Color primary = Color(0xFF145CFF);
  static const Color textGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 36),
          Container(
            height: 190,
            width: 190,
            decoration: const BoxDecoration(
              color: Color(0xFFE5E7EB),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.calendar_month,
                size: 58,
                color: Color(0xFFB9C0CC),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            "No bookings yet",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          const Text(
            "Looking for help? Browse our top\nservices and book your first job today!",
            textAlign: TextAlign.center,
            style: TextStyle(color: textGrey, height: 1.35),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                elevation: 0,
              ),
              child: const Text(
                "Browse Services",
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
