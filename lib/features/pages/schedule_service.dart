import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/booking_widgets.dart';
import 'package:ineed_customer/features/pages/speacial_request_screen.dart';
import 'package:ineed_customer/theme/booking_draft.dart';

import 'package:ineed_customer/theme/booking_colors.dart';

class ScheduleServiceScreen extends StatefulWidget {
  final BookingDraft draft;
  const ScheduleServiceScreen({super.key, required this.draft});

  @override
  State<ScheduleServiceScreen> createState() => _ScheduleServiceScreenState();
}

class _ScheduleServiceScreenState extends State<ScheduleServiceScreen> {
  late DateTime selectedDate;
  String selectedTime = "10:00 AM";

  @override
  void initState() {
    super.initState();
    selectedDate =
        widget.draft.selectedDate ??
        DateTime.now().add(const Duration(days: 1));
    selectedTime = widget.draft.selectedTime ?? "10:00 AM";
  }

  @override
  Widget build(BuildContext context) {
    final dates = List.generate(
      5,
      (i) => DateTime.now().add(Duration(days: i + 1)),
    );

    return Scaffold(
      backgroundColor: BookingColors.bg,
      appBar: const BookingAppBar(title: "Schedule Service"),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle("Select Date"),
            const SizedBox(height: 6),
            const Text(
              "Available dates for October",
              style: TextStyle(color: BookingColors.textGrey, fontSize: 12),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 78,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: dates.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, i) {
                  final d = dates[i];
                  final isSel =
                      d.year == selectedDate.year &&
                      d.month == selectedDate.month &&
                      d.day == selectedDate.day;

                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => setState(() => selectedDate = d),
                    child: Container(
                      width: 60,
                      decoration: BoxDecoration(
                        color: isSel
                            ? BookingColors.primary
                            : BookingColors.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSel
                              ? BookingColors.primary
                              : BookingColors.border,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _wk(d).toUpperCase(),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              color: isSel
                                  ? Colors.white
                                  : BookingColors.textGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "${d.day}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: isSel
                                  ? Colors.white
                                  : const Color(0xFF111827),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),
            _timeHeader("Morning"),
            const SizedBox(height: 10),
            _timeGrid(["08:00 AM", "09:00 AM", "10:00 AM", "11:00 AM"]),

            const SizedBox(height: 16),
            _timeHeader("Afternoon"),
            const SizedBox(height: 10),
            _timeGrid(["12:00 PM", "01:00 PM", "02:30 PM", "04:00 PM"]),

            const SizedBox(height: 16),
            _timeHeader("Evening"),
            const SizedBox(height: 10),
            _timeGrid(["06:00 PM", "07:30 PM"]),

            const Spacer(),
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
              builder: (_) => SpecialRequestsScreen(
                draft: widget.draft.copyWith(
                  selectedDate: selectedDate,
                  selectedTime: selectedTime,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _timeHeader(String label) {
    return Row(
      children: [
        const Icon(Icons.wb_sunny, size: 16, color: Color(0xFFF59E0B)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
      ],
    );
  }

  Widget _timeGrid(List<String> times) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: times.map((t) {
        final isSel = selectedTime == t;
        return InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => setState(() => selectedTime = t),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isSel ? BookingColors.primary : BookingColors.card,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: isSel ? BookingColors.primary : BookingColors.border,
              ),
            ),
            child: Text(
              t,
              style: TextStyle(
                color: isSel ? Colors.white : const Color(0xFF111827),
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  String _wk(DateTime d) {
    const w = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return w[d.weekday - 1];
  }
}
