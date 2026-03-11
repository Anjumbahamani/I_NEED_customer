import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/cleaning_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const bg = Color(0xFFF7F8FA);
  static const card = Colors.white;
  static const primary = Color(0xFF145CFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // top row: location + bell
              Row(
                children: [
                  const Icon(Icons.location_on, size: 18),
                  const SizedBox(width: 6),
                  const Expanded(
                    child: Text(
                      "Home - 45, Park Avenue",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.notifications_none, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // search pill
              Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Color(0xFF9AA3AF)),
                    SizedBox(width: 10),
                    Text(
                      "Search for 'AC Repair'",
                      style: TextStyle(color: Color(0xFF9AA3AF), fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              const Text(
                "Categories",
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 14),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _category(
                    context,
                    Icons.flash_on,
                    const Color(0xFFFFE2A7),
                    "Electrician",
                  ),
                  _category(
                    context,
                    Icons.ac_unit,
                    const Color(0xFFFFA7E2),
                    "AC Repair",
                  ),
                  _category(
                    context,
                    Icons.cleaning_services,
                    const Color(0xFFD0F4DE),
                    "Cleaning",
                  ),
                  _category(
                    context,
                    Icons.format_paint,
                    const Color(0xFFCDE7FF),
                    "Painting",
                  ),
                  _category(
                    context,
                    Icons.ac_unit,
                    const Color(0xFFFFA7E2),
                    "AC Repair",
                  ),
                  _category(
                    context,
                    Icons.build,
                    const Color(0xFFFFE8A3),
                    "AC Repair",
                  ),
                  _category(
                    context,
                    Icons.cleaning_services,
                    const Color(0xFFD0F4DE),
                    "Cleaning",
                  ),
                  _category(
                    context,
                    Icons.more_horiz,
                    const Color(0xFFCDE7FF),
                    "More",
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Section header with "View all"
              Row(
                children: [
                  const Text(
                    "Categories",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "View all",
                      style: TextStyle(color: primary),
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: 170,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, i) => _serviceCard(),
                ),
              ),

              const SizedBox(height: 18),
              const Text(
                "Categories",
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),

              _providerTile(),
              _providerTile(),
              _providerTile(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _category(
    BuildContext context,
    IconData icon,
    Color bg,
    String title,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CleaningServicesScreen()),
        );
      },
      child: Column(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 22),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }

  Widget _serviceCard() {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              "https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=600",
              height: 92,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Electrician Service",
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
          ),
          const SizedBox(height: 4),
          const Row(
            children: [
              Icon(Icons.star, size: 14, color: Color(0xFFFFB300)),
              SizedBox(width: 4),
              Text(
                "4.8",
                style: TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
              ),
              SizedBox(width: 8),
              Text(
                "Starts at \$60",
                style: TextStyle(fontSize: 11, color: primary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _providerTile() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
              "https://images.unsplash.com/photo-1614284012055-1a1b3c2d19c0?w=200",
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Electrician Service",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                ),
                SizedBox(height: 2),
                Text(
                  "Available in 2h",
                  style: TextStyle(color: Color(0xFF6B7280), fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.star, size: 16, color: Color(0xFFFFB300)),
          const Text(
            " 4.0",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
