import 'package:dotted_border/dotted_border.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/booking_summary_screen.dart';
import 'package:ineed_customer/features/pages/booking_widgets.dart';
import 'package:ineed_customer/theme/booking_colors.dart';
import 'package:ineed_customer/theme/booking_draft.dart';

class ChooseServiceAddressScreen extends StatefulWidget {
  final BookingDraft draft;
  const ChooseServiceAddressScreen({super.key, required this.draft});

  @override
  State<ChooseServiceAddressScreen> createState() =>
      _ChooseServiceAddressScreenState();
}

class _ChooseServiceAddressScreenState
    extends State<ChooseServiceAddressScreen> {
  late String selected;

  @override
  void initState() {
    super.initState();
    selected = widget.draft.selectedAddress;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BookingColors.bg,
      appBar: const BookingAppBar(title: "Choose Service Address"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle("Saved Addresses"),
            const SizedBox(height: 12),

            _addressTile(
              icon: Icons.home_outlined,
              title: "Home",
              sub: "123 Maple Avenue, Springfield,\nIL 62704",
              isSelected: selected == "Home",
              onTap: () => setState(() => selected = "Home"),
            ),
            const SizedBox(height: 10),
            _addressTile(
              icon: Icons.work_outline,
              title: "Work",
              sub: "456 Business Way, Suite\n200, Springfield, IL 62701",
              isSelected: selected == "Work",
              onTap: () => setState(() => selected = "Work"),
            ),

            const SizedBox(height: 12),
            DottedBorder(
              dashPattern: const [6.0, 6.0],
              color: BookingColors.border,
              strokeWidth: 1.2,
              borderType: BorderType.RRect,
              radius: const Radius.circular(14),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: BookingColors.card,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    const Text(
                      "Add New Address",
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Need service at a different location?",
                      style: TextStyle(
                        color: BookingColors.textGrey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 40,
                      width: 150,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, "/add-address");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: BookingColors.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          "+ Add Address",
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),
            const SectionTitle("Location Preview"),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                height: 160,
                width: double.infinity,
                color: BookingColors.card,
                child: Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/OpenStreetMap_Mapnik_sample.png/1024px-OpenStreetMap_Mapnik_sample.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 90),
          ],
        ),
      ),
      bottomNavigationBar: BottomPrimaryButton(
        text: "Continue",
        textColor: Colors.white,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BookingSummaryScreen(
                draft: widget.draft.copyWith(selectedAddress: selected),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _addressTile({
    required IconData icon,
    required String title,
    required String sub,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return CardBox(
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: BookingColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sub,
                    style: const TextStyle(
                      color: BookingColors.textGrey,
                      fontSize: 12,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 18,
              width: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? BookingColors.primary
                      : const Color(0xFF9AA3AF),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        height: 8,
                        width: 8,
                        decoration: const BoxDecoration(
                          color: BookingColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
