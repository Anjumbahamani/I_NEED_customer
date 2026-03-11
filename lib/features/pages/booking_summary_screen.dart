import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/booking_widgets.dart';
import 'package:ineed_customer/features/pages/payment_method_screen.dart';
import 'package:ineed_customer/theme/booking_colors.dart';
import 'package:ineed_customer/theme/booking_draft.dart';

class BookingSummaryScreen extends StatelessWidget {
  final BookingDraft draft;
  const BookingSummaryScreen({super.key, required this.draft});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BookingColors.bg,
      appBar: const BookingAppBar(title: "Booking Summary"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          children: [
            CardBox(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Deep Home Cleaning",
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _summaryDateTime(draft),
                          style: const TextStyle(
                            color: BookingColors.textGrey,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 16,
                              color: BookingColors.textGrey,
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Manhattan, NY",
                              style: TextStyle(
                                color: BookingColors.textGrey,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 52,
                      width: 52,
                      color: const Color(0xFFEAECEF),
                      child: const Icon(
                        Icons.image_outlined,
                        color: Color(0xFF9AA3AF),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            CardBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Price Details",
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 10),
                  _kv(
                    "Service Charge",
                    "\$${draft.serviceCharge.toStringAsFixed(2)}",
                  ),
                  const SizedBox(height: 8),
                  _kv(
                    "Taxes & Fees",
                    "\$${draft.taxesFees.toStringAsFixed(2)}",
                  ),
                  const SizedBox(height: 8),
                  _kv(
                    "Discounts",
                    "-\$${draft.discount.toStringAsFixed(2)}",
                    valueColor: BookingColors.primary,
                  ),
                  const Divider(height: 22, color: BookingColors.border),
                  _kv(
                    "Total Amount",
                    "\$${draft.totalAmount.toStringAsFixed(2)}",
                    bold: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            CardBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Promo Code",
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: BookingColors.border),
                          ),
                          child: Text(
                            draft.promoCode,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 44,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: BookingColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Applied",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            CardBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Payment Method",
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        height: 26,
                        width: 42,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: BookingColors.border),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          "VISA",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          draft.paymentMethod,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: Color(0xFF9AA3AF)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 90),
          ],
        ),
      ),
      bottomNavigationBar: BottomPrimaryButton(
        text: "Continue",
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PaymentMethodScreen()),
          );
        },
        textColor: Colors.white,
      ),
    );
  }

  Widget _kv(String k, String v, {bool bold = false, Color? valueColor}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            k,
            style: const TextStyle(
              color: BookingColors.textGrey,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
        Text(
          v,
          style: TextStyle(
            fontWeight: bold ? FontWeight.w900 : FontWeight.w800,
            color: valueColor ?? const Color(0xFF111827),
          ),
        ),
      ],
    );
  }

  static String _summaryDateTime(BookingDraft d) {
    final date = d.selectedDate ?? DateTime.now();
    final time = d.selectedTime ?? "10:00 AM";
    final weekday = [
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
      "Sun",
    ][date.weekday - 1];
    final month = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ][date.month - 1];
    return "$weekday, $month ${date.day} • $time";
  }
}
