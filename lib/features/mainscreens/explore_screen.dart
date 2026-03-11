// import 'package:flutter/material.dart';

// class ExploreScreen extends StatelessWidget {
//   const ExploreScreen({super.key});

//   static const bg = Color(0xFFF7F8FA);
//   static const card = Colors.white;
//   static const primary = Color(0xFF145CFF);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bg,
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Padding(
//               padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
//               child: Text(
//                 "Explore",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
//               ),
//             ),

//             // filter chips row
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Row(
//                 children: [
//                   _filterChip("Rating 4+"),
//                   const SizedBox(width: 10),
//                   _filterChip("Distance < 5km"),
//                   const SizedBox(width: 10),
//                   _filterChip("Price"),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 12),

//             Expanded(
//               child: ListView.separated(
//                 padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//                 itemCount: 6,
//                 separatorBuilder: (_, __) => const SizedBox(height: 12),
//                 itemBuilder: (_, __) => _providerCard(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _filterChip(String label) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF1F3F6),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
//           ),
//           const SizedBox(width: 6),
//           const Icon(
//             Icons.keyboard_arrow_down,
//             size: 18,
//             color: Color(0xFF6B7280),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _providerCard() {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: card,
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.network(
//                   "https://images.unsplash.com/photo-1523413651479-597eb2da0ad6?w=400",
//                   height: 56,
//                   width: 56,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               const Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             "James Wilson",
//                             style: TextStyle(
//                               fontWeight: FontWeight.w800,
//                               fontSize: 13,
//                             ),
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                         SizedBox(width: 8),
//                         _AvailableChip(),
//                       ],
//                     ),
//                     SizedBox(height: 6),
//                     Row(
//                       children: [
//                         Icon(Icons.star, size: 14, color: Color(0xFFFFB300)),
//                         SizedBox(width: 4),
//                         Text(
//                           "4.8",
//                           style: TextStyle(
//                             fontWeight: FontWeight.w700,
//                             fontSize: 12,
//                           ),
//                         ),
//                         SizedBox(width: 6),
//                         Text(
//                           "(89 reviews)",
//                           style: TextStyle(
//                             color: Color(0xFF6B7280),
//                             fontSize: 12,
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       "2.5 km away • From \$50",
//                       style: TextStyle(color: Color(0xFF6B7280), fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: () {},
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: const Color(0xFF111827),
//                     side: const BorderSide(color: Color(0xFFE5E7EB)),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                     elevation: 0,
//                   ),
//                   child: const Text(
//                     "View Profile",
//                     style: TextStyle(fontWeight: FontWeight.w700),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primary,
//                     padding: const EdgeInsets.symmetric(vertical: 12),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: const Text(
//                     "Book Now",
//                     style: TextStyle(
//                       fontWeight: FontWeight.w700,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _AvailableChip extends StatelessWidget {
//   const _AvailableChip();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: const Color(0xFFE7F7EE),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: const Text(
//         "Available Today",
//         style: TextStyle(
//           color: Color(0xFF2E7D32),
//           fontSize: 10,
//           fontWeight: FontWeight.w800,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import 'package:ineed_customer/features/pages/provider_profileScreen.dart';
import 'package:ineed_customer/features/pages/service_details.dart';
import 'package:ineed_customer/theme/booking_draft.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const bg = Color(0xFFF7F8FA);
  static const card = Colors.white;
  static const primary = Color(0xFF145CFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Text(
                "Explore",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              ),
            ),

            // FILTER CHIPS (same as your UI)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _filterChip("Rating 4+"),
                  const SizedBox(width: 10),
                  _filterChip("Distance < 5km"),
                  const SizedBox(width: 10),
                  _filterChip("Price"),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: 6,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) => _providerCard(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 6),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: Color(0xFF6B7280),
          ),
        ],
      ),
    );
  }

  Widget _providerCard(BuildContext context) {
    // sample data (replace with API later)
    final providerName = "James Wilson";
    final providerRating = 4.8;
    final providerReviews = 89;
    final providerDistance = "2.5 km away";
    final providerFromPrice = 50;
    final providerImage =
        "https://images.unsplash.com/photo-1523413651479-597eb2da0ad6?w=400";

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  providerImage,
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
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            providerName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const _AvailableChip(),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 14,
                          color: Color(0xFFFFB300),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          providerRating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "($providerReviews reviews)",
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "$providerDistance • From \$$providerFromPrice",
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProviderProfileScreen(
                          name: providerName,
                          rating: providerRating,
                          reviews: providerReviews,
                          distanceText: providerDistance,
                          fromPrice: providerFromPrice,
                          imageUrl: providerImage,
                        ),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF111827),
                    side: const BorderSide(color: Color(0xFFE5E7EB)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    elevation: 0,
                  ),
                  child: const Text(
                    "View Profile",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // Book Now -> Service Details screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ServiceDetailsScreen(draft: BookingDraft.sample()),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Book Now",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AvailableChip extends StatelessWidget {
  const _AvailableChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE7F7EE),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        "Available Today",
        style: TextStyle(
          color: Color(0xFF2E7D32),
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
