import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    final isSmall = w < 360;
    final pad = isSmall ? 14.0 : 18.0;

    final headerTitleSize = isSmall ? 22.0 : 26.0;
    final headerSubSize = isSmall ? 13.0 : 16.0;

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(pad),
          child: Column(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: isSmall ? 50 : 60,
                        height: isSmall ? 50 : 60,
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          LucideIcons.history,
                          size: isSmall ? 32 : 40,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ticket History',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: headerTitleSize,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Purchased tickets',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: headerSubSize,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 14),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    child: Row(
                      children: const [
                        Icon(
                          LucideIcons.calendarDays,
                          size: 25,
                          color: Colors.blue,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Go to',
                          style: TextStyle(fontSize: 18),
                        ),
                        Spacer(),
                        Icon(Icons.keyboard_arrow_down),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: StreamBuilder<DatabaseEvent>(
                    stream: FirebaseDatabase.instance.ref('Kapunungan/plateNum').onValue,
                    builder: (context, snapshot) {
                      final items = _readHistoryItems(snapshot.data?.snapshot.value);

                      if (items.isEmpty) {
                        return const Text(
                          'No history yet.',
                          style: TextStyle(color: Colors.grey),
                        );
                      }

                      return Column(
                        children: items
                            .map(
                              (item) => TicketItem(
                                item.plateNum,
                                '${item.date} - ${item.time}',
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryItem {
  const _HistoryItem({
    required this.key,
    required this.plateNum,
    required this.date,
    required this.time,
  });

  final String key;
  final String plateNum;
  final String date;
  final String time;
}

List<_HistoryItem> _readHistoryItems(Object? raw) {
  if (raw is! Map) {
    return const [];
  }

  final list = <_HistoryItem>[];
  for (final entry in raw.entries) {
    final key = entry.key.toString();
    final value = entry.value;
    if (value is! Map) {
      continue;
    }

    final plate = value['plateNum']?.toString() ?? '';
    final date = value['date']?.toString() ?? '';
    final time = value['time']?.toString() ?? '';

    if (plate.isEmpty) {
      continue;
    }

    list.add(
      _HistoryItem(
        key: key,
        plateNum: plate,
        date: date,
        time: time,
      ),
    );
  }

  list.sort((a, b) => _plateIndex(b.key).compareTo(_plateIndex(a.key)));
  return list;
}

int _plateIndex(String key) {
  if (!key.startsWith('platenum')) {
    return 0;
  }
  return int.tryParse(key.substring('platenum'.length)) ?? 0;
}

class TicketItem extends StatelessWidget {
  const TicketItem(this.code, this.date, {super.key});

  final String code;
  final String date;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isSmall = w < 360;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.white,
        ),
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 36,
              margin: const EdgeInsets.only(left: 10),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                LucideIcons.ticket,
                size: 18,
                color: Colors.blue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    code,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: isSmall ? 15 : 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    date,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
