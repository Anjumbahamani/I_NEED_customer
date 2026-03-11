import 'package:flutter/material.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  static const Color bg = Color(0xFFF7F8FA);
  static const Color card = Colors.white;
  static const Color primary = Color(0xFF145CFF);
  static const Color textGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    final items = <_Msg>[
      _Msg(
        name: "John – Electrician",
        message: "I can arrive between 2 and 4 p…",
        time: "10:45 AM",
        unread: true,
      ),
      _Msg(
        name: "Sarah – Plumbing",
        message: "Sent you a quote for the kitchen…",
        time: "9:30 AM",
        unread: false,
      ),
      _Msg(
        name: "Mike – House Cleaning",
        message: "Thanks! See you on Tuesday.",
        time: "Yesterday",
        unread: false,
      ),
      _Msg(
        name: "Customer Support",
        message: "Your ticket #1234 has been…",
        time: "Oct 24",
        unread: true,
      ),
      _Msg(
        name: "Elena – Landscaping",
        message: "The replacement plants are ready.",
        time: "Oct 22",
        unread: false,
      ),
    ];

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Messages",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 14),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(22),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: const Row(
                  children: [
                    Icon(Icons.search, size: 20, color: Color(0xFF9AA3AF)),
                    SizedBox(width: 10),
                    Text(
                      "Search conversations...",
                      style: TextStyle(color: Color(0xFF9AA3AF), fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, color: Color(0xFFEAECEF)),
                itemBuilder: (context, i) => _MessageRow(msg: items[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Msg {
  final String name;
  final String message;
  final String time;
  final bool unread;
  const _Msg({
    required this.name,
    required this.message,
    required this.time,
    required this.unread,
  });
}

class _MessageRow extends StatelessWidget {
  const _MessageRow({required this.msg});

  final _Msg msg;

  static const Color primary = Color(0xFF145CFF);
  static const Color textGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundImage: NetworkImage(
                "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200",
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    msg.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    msg.message,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: textGrey, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  msg.time,
                  style: TextStyle(
                    fontSize: 11,
                    color: msg.unread ? primary : textGrey,
                    fontWeight: msg.unread ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                if (msg.unread)
                  Container(
                    height: 8,
                    width: 8,
                    decoration: const BoxDecoration(
                      color: primary,
                      shape: BoxShape.circle,
                    ),
                  )
                else
                  const SizedBox(height: 8, width: 8),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
