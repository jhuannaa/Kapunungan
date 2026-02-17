import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'history.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key, this.onNavigateToTab});

  final ValueChanged<int>? onNavigateToTab;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    final isSmall = w < 360;
    final isPhone = w < 600;

    final pagePad = isSmall ? 14.0 : 18.0;
    final title1 = isSmall ? 18.0 : 23.0;
    final title2 = isSmall ? 20.0 : 25.0;

    final bigCardRadius = 24.0;

    final avatarSize = isSmall ? 52.0 : 60.0;
    final avatarText = isSmall ? 18.0 : 20.0;

    final statIconBox = isSmall ? 36.0 : 40.0;
    final statLabel = isSmall ? 16.0 : 18.0;
    final statValue = isSmall ? 24.0 : 28.0;

    final actionIcon = isSmall ? 44.0 : 50.0;
    final actionLabel = isSmall ? 16.0 : 18.0;

    final brandBlue = const Color.fromARGB(255, 9, 65, 110);
    final accentPurple = const Color.fromARGB(255, 66, 32, 161);

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(pagePad),
          child: Column(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(bigCardRadius),
                ),
                child: Padding(
                  padding: EdgeInsets.all(isSmall ? 14 : 18),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: avatarSize,
                            height: avatarSize,
                            decoration: const BoxDecoration(
                              color: Color.fromARGB(255, 9, 65, 110),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'S1',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: avatarText,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Welcome Back',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: title1,
                                    color: const Color.fromARGB(255, 83, 83, 83),
                                  ),
                                ),
                                Text(
                                  'Staff 1',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: title2,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),
                      const Divider(height: 1, thickness: 1, color: Color(0xFFE6E6EF)),
                      const SizedBox(height: 14),

                      Row(
                        children: [
                          Expanded(
                            child: _TicketsStatBox(
                              iconBoxSize: statIconBox,
                              labelSize: statLabel,
                              valueSize: statValue,
                              labelColor: accentPurple,
                              iconColor: accentPurple,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _RevenueStatBox(
                              iconBoxSize: statIconBox,
                              labelSize: statLabel,
                              valueSize: statValue,
                              labelColor: accentPurple,
                              iconColor: accentPurple,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              LayoutBuilder(
                builder: (context, c) {
                  final maxW = c.maxWidth;
                  final gap = 14.0;
                  final tileWidth = isPhone ? (maxW - gap) / 2 : 220.0;

                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    alignment: WrapAlignment.center,
                    children: [
                      _ActionTile(
                        width: tileWidth,
                        icon: LucideIcons.plus,
                        label: 'Buy Ticket',
                        iconSize: actionIcon,
                        labelSize: actionLabel,
                        bg: brandBlue,
                        onTap: () {
                          onNavigateToTab?.call(1);
                        },
                      ),
                      _ActionTile(
                        width: tileWidth,
                        icon: LucideIcons.history,
                        label: 'History',
                        iconSize: actionIcon,
                        labelSize: actionLabel,
                        bg: brandBlue,
                        onTap: () {
                          onNavigateToTab?.call(2);
                        },
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 16),

              Card(
                child: Padding(
                  padding: EdgeInsets.all(isSmall ? 14 : 16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Recent History',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: isSmall ? 18 : 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.blue.withOpacity(0.12),
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            onPressed: () => onNavigateToTab?.call(2),
                            child: Text(
                              'View All',
                              style: TextStyle(
                                fontSize: isSmall ? 14 : 16,
                                color: brandBlue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      StreamBuilder<DatabaseEvent>(
                        stream: FirebaseDatabase.instance.ref('Kapunungan/plateNum').onValue,
                        builder: (context, snapshot) {
                          final items = _readRecentItems(snapshot.data?.snapshot.value);
                          if (items.isEmpty) {
                            return const Text(
                              'No recent history yet.',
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
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecentItem {
  const _RecentItem({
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

List<_RecentItem> _readRecentItems(Object? raw) {
  if (raw is! Map) {
    return const [];
  }

  final list = <_RecentItem>[];
  for (final entry in raw.entries) {
    final key = entry.key.toString();
    final value = entry.value;
    if (value is! Map) {
      continue;
    }

    final plateNum = value['plateNum']?.toString() ?? '';
    final date = value['date']?.toString() ?? '';
    final time = value['time']?.toString() ?? '';
    if (plateNum.isEmpty) {
      continue;
    }

    list.add(
      _RecentItem(
        key: key,
        plateNum: plateNum,
        date: date,
        time: time,
      ),
    );
  }

  list.sort((a, b) => _plateIndex(b.key).compareTo(_plateIndex(a.key)));
  return list.take(2).toList();
}

int _plateIndex(String key) {
  if (!key.startsWith('platenum')) {
    return 0;
  }
  return int.tryParse(key.substring('platenum'.length)) ?? 0;
}

class _TicketsStatBox extends StatelessWidget {
  const _TicketsStatBox({
    required this.iconBoxSize,
    required this.labelSize,
    required this.valueSize,
    required this.labelColor,
    required this.iconColor,
  });

  final double iconBoxSize;
  final double labelSize;
  final double valueSize;
  final Color labelColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final countRef = FirebaseDatabase.instance.ref('Kapunungan/Count');
    return StreamBuilder<DatabaseEvent>(
      stream: countRef.onValue,
      builder: (context, snapshot) {
        final value = _readTickets(snapshot.data?.snapshot.value);
        return _StatBox(
          icon: LucideIcons.ticket,
          label: 'Tickets',
          value: value.toString(),
          iconBoxSize: iconBoxSize,
          labelSize: labelSize,
          valueSize: valueSize,
          labelColor: labelColor,
          iconColor: iconColor,
        );
      },
    );
  }

  int _readTickets(Object? raw) {
    if (raw is num) {
      return raw.toInt();
    }
    if (raw is Map) {
      final dynamic fromTicketsKey = raw['tickets'];
      if (fromTicketsKey is num) {
        return fromTicketsKey.toInt();
      }
    }
    return 0;
  }
}

class _RevenueStatBox extends StatelessWidget {
  const _RevenueStatBox({
    required this.iconBoxSize,
    required this.labelSize,
    required this.valueSize,
    required this.labelColor,
    required this.iconColor,
  });

  final double iconBoxSize;
  final double labelSize;
  final double valueSize;
  final Color labelColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final countRef = FirebaseDatabase.instance.ref('Kapunungan/Count');
    return StreamBuilder<DatabaseEvent>(
      stream: countRef.onValue,
      builder: (context, snapshot) {
        final revenue = _readRevenue(snapshot.data?.snapshot.value);
        return _StatBox(
          icon: LucideIcons.handCoins,
          label: 'Earnings',
          value: 'P $revenue',
          iconBoxSize: iconBoxSize,
          labelSize: labelSize,
          valueSize: valueSize,
          labelColor: labelColor,
          iconColor: iconColor,
        );
      },
    );
  }

  int _readRevenue(Object? raw) {
    if (raw is num) {
      return raw.toInt();
    }
    if (raw is Map) {
      final dynamic fromRevenueKey = raw['revenue'];
      if (fromRevenueKey is num) {
        return fromRevenueKey.toInt();
      }
    }
    return 0;
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.icon,
    required this.label,
    required this.value,
    required this.iconBoxSize,
    required this.labelSize,
    required this.valueSize,
    required this.labelColor,
    required this.iconColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final double iconBoxSize;
  final double labelSize;
  final double valueSize;
  final Color labelColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color.fromARGB(255, 208, 207, 223).withOpacity(0.2),
        border: Border.all(
          color: const Color.fromARGB(255, 208, 207, 223).withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: iconBoxSize,
                height: iconBoxSize,
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Icon(icon, size: iconBoxSize * 0.62, color: iconColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: labelSize,
                    color: labelColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.center,
            child: Text(
              value,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: valueSize,
                color: Colors.black,
                fontWeight: FontWeight.w700,
                height: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.width,
    required this.icon,
    required this.label,
    required this.iconSize,
    required this.labelSize,
    required this.bg,
    required this.onTap,
  });

  final double width;
  final IconData icon;
  final String label;
  final double iconSize;
  final double labelSize;
  final Color bg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Column(
              children: [
                Container(
                  height: iconSize,
                  width: iconSize,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Icon(icon, size: iconSize * 0.6, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: labelSize,
                    color: bg,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


