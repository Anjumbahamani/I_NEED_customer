import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/chat_page.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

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
          "Live Tracking",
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
      body: Stack(
        children: [
          // Map placeholder (replace with GoogleMap later when backend/map is ready)
          Positioned.fill(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(0),
              ),
              child: Image.network(
                "https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/OpenStreetMap_Mapnik_sample.png/1024px-OpenStreetMap_Mapnik_sample.png",
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Small top status pill
          Positioned(
            left: 20,
            right: 20,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: border),
              ),
              child: Row(
                children: const [
                  Icon(Icons.timer_outlined, size: 18, color: primary),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Professional arriving in 15 mins",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Icon(Icons.my_location, size: 18, color: textGrey),
                ],
              ),
            ),
          ),

          // Bottom sheet card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
              decoration: const BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // handle
                  Container(
                    height: 5,
                    width: 46,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1D5DB),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Status chip
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: success.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.directions_walk, size: 18, color: success),
                        SizedBox(width: 8),
                        Text(
                          "Professional On The Way",
                          style: TextStyle(
                            color: success,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Provider card
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundImage: NetworkImage(
                            "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200",
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "James Wilson",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 13,
                                ),
                              ),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    size: 14,
                                    color: Color(0xFFFFB300),
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    "4.8",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    "(89 reviews)",
                                    style: TextStyle(
                                      color: textGrey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        _MiniAction(icon: Icons.chat_bubble_outline),
                        const SizedBox(width: 10),
                        _MiniAction(icon: Icons.call_outlined),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Service details
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Service Details",
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        SizedBox(height: 10),
                        _InfoRow(
                          icon: Icons.cleaning_services_outlined,
                          text: "Full Home Deep Cleaning",
                        ),
                        SizedBox(height: 8),
                        _InfoRow(
                          icon: Icons.location_on_outlined,
                          text: "Home • 45, Park Avenue",
                        ),
                        SizedBox(height: 8),
                        _InfoRow(
                          icon: Icons.calendar_month_outlined,
                          text: "Tue, Oct 24 • 10:00 AM",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Progress / timeline
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Tracking Status",
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        SizedBox(height: 12),
                        _StepRow(
                          done: true,
                          title: "Booking Confirmed",
                          subtitle: "We received your request",
                        ),
                        _StepRow(
                          done: true,
                          title: "Professional Assigned",
                          subtitle: "James Wilson accepted the job",
                        ),
                        _StepRow(
                          done: false,
                          title: "On The Way",
                          subtitle: "Arriving soon",
                        ),
                        _StepRow(
                          done: false,
                          title: "Service Started",
                          subtitle: "Work will begin at your location",
                        ),
                        _StepRow(
                          done: false,
                          title: "Completed",
                          subtitle: "You’ll be able to rate the service",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Bottom buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (_) => const ChatScreen(),
                            //   ),
                            // );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF111827),
                            side: const BorderSide(color: border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            backgroundColor: card,
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ChatScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text(
                            "Message",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniAction extends StatelessWidget {
  final IconData icon;
  const _MiniAction({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      width: 38,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: const Color(0xFF111827), size: 18),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: LiveTrackingScreen.textGrey),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: LiveTrackingScreen.textGrey,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}

class _StepRow extends StatelessWidget {
  final bool done;
  final String title;
  final String subtitle;

  const _StepRow({
    required this.done,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final color = done ? LiveTrackingScreen.success : const Color(0xFF9AA3AF);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 18,
            width: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? LiveTrackingScreen.success : Colors.transparent,
              border: Border.all(color: color, width: 2),
            ),
            child: done
                ? const Icon(Icons.check, size: 12, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: LiveTrackingScreen.textGrey,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
