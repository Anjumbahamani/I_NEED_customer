import 'package:flutter/material.dart';
import 'package:ineed_customer/features/pages/booking_confirmation.dart';

class PaymentMethodScreen extends StatefulWidget {
  final double amount;
  const PaymentMethodScreen({super.key, this.amount = 145.00});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  static const bg = Color(0xFFF7F8FA);
  static const card = Colors.white;
  static const primary = Color(0xFF145CFF);
  static const border = Color(0xFFE5E7EB);
  static const textGrey = Color(0xFF6B7280);

  String selected = "Google Pay";

  @override
  Widget build(BuildContext context) {
    final amountText = widget.amount.toStringAsFixed(2);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Payment Method",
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
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      "Total Amount to Pay",
                      style: TextStyle(
                        color: textGrey,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      "\$$amountText",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  const _SectionLabel("UPI"),
                  const SizedBox(height: 8),
                  _OptionTile(
                    title: "Google Pay",
                    leading: _PayIcon(
                      label: "G",
                      bg: Color(0xFFEFF4FF),
                      fg: primary,
                    ),
                    selected: selected == "Google Pay",
                    onTap: () => setState(() => selected = "Google Pay"),
                  ),
                  const SizedBox(height: 10),
                  _OptionTile(
                    title: "PhonePe",
                    leading: const _PayIcon(
                      label: "P",
                      bg: Color(0xFFF3E8FF),
                      fg: Color(0xFF7C3AED),
                    ),
                    selected: selected == "PhonePe",
                    onTap: () => setState(() => selected = "PhonePe"),
                  ),

                  const SizedBox(height: 18),
                  const _SectionLabel("CARDS"),
                  const SizedBox(height: 8),
                  _OptionTile(
                    title: "•••• •••• •••• 4242",
                    subtitle: "Expires 12/26",
                    leading: const Icon(
                      Icons.credit_card,
                      color: Color(0xFF111827),
                    ),
                    selected: selected == "Card",
                    onTap: () => setState(() => selected = "Card"),
                  ),
                  const SizedBox(height: 10),
                  _BorderButton(
                    text: "Add New Card",
                    icon: Icons.add_circle_outline,
                    onTap: () {},
                  ),

                  const SizedBox(height: 18),
                  const _SectionLabel("OTHERS"),
                  const SizedBox(height: 8),
                  _OptionTile(
                    title: "Net Banking",
                    leading: const Icon(
                      Icons.account_balance_outlined,
                      color: Color(0xFF111827),
                    ),
                    selected: selected == "Net Banking",
                    onTap: () => setState(() => selected = "Net Banking"),
                  ),
                  const SizedBox(height: 10),
                  _OptionTile(
                    title: "Digital Wallets",
                    leading: const Icon(
                      Icons.account_balance_wallet_outlined,
                      color: Color(0xFF111827),
                    ),
                    selected: selected == "Digital Wallets",
                    onTap: () => setState(() => selected = "Digital Wallets"),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Pay Button (full width like screenshot)
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 14),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BookingConfirmationScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    "Pay \$$amountText",
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF9AA3AF),
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.4,
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final Widget leading;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _OptionTile({
    required this.leading,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });

  static const card = Colors.white;
  static const border = Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: card,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              SizedBox(width: 30, height: 30, child: Center(child: leading)),
              const SizedBox(width: 10),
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
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle!,
                        style: const TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              _Radio(selected: selected),
            ],
          ),
        ),
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  final bool selected;
  const _Radio({required this.selected});

  static const primary = Color(0xFF145CFF);

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

class _BorderButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;
  const _BorderButton({
    required this.text,
    required this.icon,
    required this.onTap,
  });

  static const border = Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: const Color(0xFF145CFF), size: 18),
        label: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF145CFF),
            fontWeight: FontWeight.w900,
          ),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: const BorderSide(color: border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

class _PayIcon extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const _PayIcon({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 26,
      width: 26,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(color: fg, fontWeight: FontWeight.w900, fontSize: 12),
      ),
    );
  }
}
