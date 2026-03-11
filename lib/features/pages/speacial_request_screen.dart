import 'package:dotted_border/dotted_border.dart';
import 'package:dotted_border/dotted_border.dart' as db;
import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/booking_widgets.dart';
import 'package:ineed_customer/features/pages/choose_service_address_screen.dart';
import 'package:ineed_customer/theme/booking_colors.dart';
import 'package:ineed_customer/theme/booking_draft.dart';

class SpecialRequestsScreen extends StatefulWidget {
  final BookingDraft draft;
  const SpecialRequestsScreen({super.key, required this.draft});

  @override
  State<SpecialRequestsScreen> createState() => _SpecialRequestsScreenState();
}

class _SpecialRequestsScreenState extends State<SpecialRequestsScreen> {
  late TextEditingController controller;
  int photos = 0;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.draft.bookingNotes);
    photos = widget.draft.uploadedPhotosCount;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BookingColors.bg,
      appBar: const BookingAppBar(title: "Special Requests"),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle("Booking Notes"),
            const SizedBox(height: 6),
            const Text(
              "Provide any specific instructions or\nentry details for our professional.",
              style: TextStyle(
                color: BookingColors.textGrey,
                fontSize: 12,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 10),

            CardBox(
              padding: EdgeInsets.zero,
              child: TextField(
                controller: controller,
                maxLines: 6,
                decoration: const InputDecoration(
                  hintText: "Type here...",
                  hintStyle: TextStyle(color: Color(0xFF9AA3AF)),
                  contentPadding: EdgeInsets.all(14),
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 16),
            const SectionTitle("Add Photos"),
            const SizedBox(height: 6),
            const Text(
              "Upload images of the issue to help our\nprofessional prepare with the right\ntools.",
              style: TextStyle(
                color: BookingColors.textGrey,
                fontSize: 12,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: db.DottedBorder(
                    dashPattern: const <double>[6, 6],
                    color: BookingColors.border,
                    strokeWidth: 1.2,
                    borderType: db.BorderType.RRect,
                    radius: const Radius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => setState(() => photos++),
                      child: SizedBox(
                        height: 92,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.cloud_upload_outlined,
                              color: BookingColors.primary,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              photos == 0 ? "UPLOAD" : "UPLOADED ($photos)",
                              style: const TextStyle(
                                color: BookingColors.primary,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CardBox(
                    child: InkWell(
                      onTap: () => setState(() => photos++),
                      child: const SizedBox(
                        height: 68,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image_outlined,
                              color: Color(0xFF9AA3AF),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "GALLERY",
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),
            const SizedBox(height: 6),
            const Center(
              child: Text(
                "You can always update these notes later",
                style: TextStyle(
                  color: BookingColors.textGrey,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomPrimaryButton(
        text: "Continue  →",
        textColor: Colors.white,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChooseServiceAddressScreen(
                draft: widget.draft.copyWith(
                  bookingNotes: controller.text,
                  uploadedPhotosCount: photos,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
