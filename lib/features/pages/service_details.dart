import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/booking_widgets.dart';
import 'package:ineed_customer/features/pages/schedule_service.dart';
import 'package:ineed_customer/theme/booking_colors.dart';
import 'package:ineed_customer/theme/booking_draft.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final BookingDraft draft;
  const ServiceDetailsScreen({super.key, required this.draft});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BookingColors.bg,
      appBar: const BookingAppBar(title: "Full Home Cleaning"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                "https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=1200",
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 14),

            Text(
              draft.serviceTitle,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.star, size: 16, color: Color(0xFFFFB300)),
                const SizedBox(width: 6),
                Text(
                  "${draft.rating}",
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(width: 6),
                Text(
                  "(${draft.reviews} reviews)",
                  style: const TextStyle(
                    color: BookingColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CardBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "FIXED PRICE",
                          style: TextStyle(
                            color: BookingColors.primary,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "\$${draft.fixedPrice.toInt()}",
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CardBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "EST. TIME",
                          style: TextStyle(
                            color: BookingColors.primary,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          draft.duration,
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            CardBox(
              child: Row(
                children: [
                  Container(
                    height: 34,
                    width: 34,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "PS",
                      style: TextStyle(
                        color: BookingColors.primary,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "ProClean Services",
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "4.9 • Provider Rating",
                          style: TextStyle(
                            color: BookingColors.textGrey,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "View Profile",
                      style: TextStyle(
                        color: BookingColors.primary,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            const SectionTitle("What's Included"),
            const SizedBox(height: 10),
            const BulletRow(
              icon: Icons.check_circle,
              color: BookingColors.success,
              text: "Complete floor scrubbing and disinfection",
            ),
            const BulletRow(
              icon: Icons.check_circle,
              color: BookingColors.success,
              text: "Kitchen deep cleaning including cabinets",
            ),
            const BulletRow(
              icon: Icons.check_circle,
              color: BookingColors.success,
              text: "Window interior cleaning & dusting",
            ),
            const BulletRow(
              icon: Icons.check_circle,
              color: BookingColors.success,
              text: "Bathroom descaling and tile cleaning",
            ),

            const SizedBox(height: 6),
            const SectionTitle("What's Excluded"),
            const SizedBox(height: 10),
            const BulletRow(
              icon: Icons.cancel,
              color: BookingColors.danger,
              text: "Exterior wall or roof cleaning",
            ),
            const BulletRow(
              icon: Icons.cancel,
              color: BookingColors.danger,
              text: "Heavy furniture moving",
            ),

            const SizedBox(height: 6),
            const SectionTitle("Customer Reviews"),
            const SizedBox(height: 10),
            CardBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        draft.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Row(
                        children: List.generate(
                          5,
                          (_) => const Icon(
                            Icons.star,
                            size: 16,
                            color: Color(0xFFFFB300),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "${draft.reviews} reviews",
                        style: const TextStyle(
                          color: BookingColors.primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _ratingBar(5, 0.70),
                  _ratingBar(4, 0.20),
                  _ratingBar(3, 0.05),
                  _ratingBar(2, 0.03),
                  _ratingBar(1, 0.02),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: BottomPrimaryButton(
        text: "Book Service",
        textColor: Colors.white,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ScheduleServiceScreen(draft: draft),
            ),
          );
        },
      ),
    );
  }

  Widget _ratingBar(int star, double v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 16,
            child: Text(
              "$star",
              style: const TextStyle(
                color: BookingColors.textGrey,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: v,
                minHeight: 8,
                backgroundColor: const Color(0xFFEFF4FF),
                valueColor: const AlwaysStoppedAnimation(BookingColors.primary),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 34,
            child: Text(
              "${(v * 100).toInt()}%",
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: BookingColors.textGrey,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
