import 'package:flutter/material.dart';

class CancelServiceScreen extends StatefulWidget {
  const CancelServiceScreen({super.key});

  @override
  State<CancelServiceScreen> createState() => _CancelServiceScreenState();
}

class _CancelServiceScreenState extends State<CancelServiceScreen> {
  static const bg = Color(0xFFF7F8FA);
  static const card = Colors.white;
  static const primary = Color(0xFF145CFF);
  static const border = Color(0xFFE5E7EB);
  static const textGrey = Color(0xFF6B7280);
  static const danger = Color(0xFFEF4444);

  String? selectedReason;

  final reasons = const [
    "Found a better price elsewhere",
    "Booked by mistake",
    "Professional is taking too long",
    "Change of plans",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    final canContinue = selectedReason != null;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Cancel Service",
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
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // warning card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEEEE),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFFFD1D1)),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.info_outline, color: danger),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Cancelling may affect your booking priority.\nIf the professional is delayed, you can also message them.",
                            style: TextStyle(
                              color: Color(0xFF7F1D1D),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              height: 1.25,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    "Select a Reason",
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                  ),
                  const SizedBox(height: 10),

                  // reasons list
                  ...reasons.map(
                    (r) => _ReasonTile(
                      text: r,
                      selected: selectedReason == r,
                      onTap: () => setState(() => selectedReason = r),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // optional note box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Additional Note (optional)",
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 10),
                        _NoteField(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom buttons
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: card,
                        side: const BorderSide(color: border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        "Keep Booking",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: canContinue
                          ? () {
                              // You can navigate to a "Cancelled" result screen if you want
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text("Booking Cancelled"),
                                  content: Text("Reason: $selectedReason"),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.popUntil(
                                        context,
                                        (r) => r.isFirst,
                                      ),
                                      child: const Text("OK"),
                                    ),
                                  ],
                                ),
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: danger,
                        disabledBackgroundColor: danger.withOpacity(0.4),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        "Cancel Service",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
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

class _ReasonTile extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _ReasonTile({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  static const card = Colors.white;
  static const border = Color(0xFFE5E7EB);
  static const primary = Color(0xFF145CFF);
  static const textGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: card,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 12.5,
                    ),
                  ),
                ),
                Container(
                  height: 18,
                  width: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? primary : const Color(0xFF9AA3AF),
                      width: 2,
                    ),
                  ),
                  child: selected
                      ? Center(
                          child: Container(
                            height: 8,
                            width: 8,
                            decoration: const BoxDecoration(
                              color: primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NoteField extends StatelessWidget {
  const _NoteField();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: const TextField(
        maxLines: 4,
        decoration: InputDecoration(
          hintText: "Write something...",
          hintStyle: TextStyle(
            color: Color(0xFF9AA3AF),
            fontWeight: FontWeight.w600,
          ),
          contentPadding: EdgeInsets.all(12),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
