import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'home.dart';
import 'buyTicket.dart';
import 'history.dart';

import 'package:flutter_application_1/core/configurations/flavors.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  List<Widget> get _pages => [
        HomePage(
          onNavigateToTab: (index) => setState(() => _selectedIndex = index),
        ),
        const BuyTicketPage(),
        const HistoryPage(),
      ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;

    final isSmall = w < 360;
    final isPhone = w < 600;

    final appBarHeight = isSmall ? 78.0 : (isPhone ? 90.0 : 100.0);
    final logoHeight = isSmall ? 42.0 : (isPhone ? 52.0 : 60.0);

    final titleSize = isSmall ? 16.0 : (isPhone ? 20.0 : 23.0);
    final subtitleSize = isSmall ? 12.0 : (isPhone ? 14.0 : 18.0);

    final bottomNavHeight = isSmall ? 68.0 : 80.0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: appBarHeight,
        titleSpacing: 0,
        title: Padding(
          padding: EdgeInsets.only(right: isSmall ? 8 : 12),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 12),
                child: Image.asset(
                  'assets/images/logo.png',
                  height: logoHeight,
                  fit: BoxFit.contain,
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title (won't overflow)
                    Text(
                      'Danao Terminal Operations',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 2),

                    // Subtitle (won't overflow)
                    Text(
                      'Kapunungan Ticketing System',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: subtitleSize,
                        color: const Color.fromARGB(133, 14, 13, 13),
                      ),
                    ),

                    // Flavor label (hidden in prod)
                    if (F.appFlavor != Flavor.prod) ...[
                      const SizedBox(height: 3),
                      Text(
                        'Viewing as ${F.name}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color.fromARGB(255, 238, 48, 48),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(child: _pages[_selectedIndex]),

      bottomNavigationBar: SizedBox(
        height: bottomNavHeight,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(LucideIcons.ticket),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(LucideIcons.plus),
              label: 'Buy Ticket',
            ),
            BottomNavigationBarItem(
              icon: Icon(LucideIcons.history),
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }
}
