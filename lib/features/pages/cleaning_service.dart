import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/service_details.dart';
import 'package:ineed_customer/theme/booking_draft.dart';

class CleaningServicesScreen extends StatelessWidget {
  const CleaningServicesScreen({super.key});

  static const bg = Color(0xFFF7F8FA);
  static const card = Colors.white;
  static const primary = Color(0xFF145CFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text("Cleaning Services"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          const SizedBox(width: 6),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // blue banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sparkling Home",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Book expert cleaners for your\nhome or office today.",
                    style: TextStyle(color: Color(0xFFDDE7FF), height: 1.25),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            Expanded(
              child: ListView.separated(
                itemCount: 6,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) => _serviceTile(
                  context,
                  title: i == 0
                      ? "Bathroom Deep Cleaning"
                      : i == 1
                      ? "Kitchen Cleaning"
                      : i == 2
                      ? "Full Home Cleaning"
                      : i == 3
                      ? "Sofa & Carpet Cleaning"
                      : i == 4
                      ? "Window Cleaning"
                      : "Office Cleaning",
                  price: i == 0
                      ? 25
                      : i == 1
                      ? 35
                      : i == 2
                      ? 80
                      : i == 3
                      ? 40
                      : i == 4
                      ? 20
                      : 60,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceTile(
    BuildContext context, {
    required String title,
    required int price,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ServiceDetailsScreen(
                draft: BookingDraft(
                  serviceTitle: title,
                  rating: 4.8,
                  reviews: 124,
                  fixedPrice: price.toDouble(),
                  duration: "3-4 Hours",
                ),
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  "https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=400",
                  height: 56,
                  width: 56,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Intensive scrubbing\nfor a germ-free bathroom.",
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 11,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Starts from \$$price",
                      style: const TextStyle(
                        color: primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                height: 34,
                child: ElevatedButton(
                  onPressed: () {
                    // keep your Add logic here
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: const Text("Add"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
