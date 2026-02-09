import 'package:flutter/material.dart';
import 'home.dart';
import 'buyTicket.dart';
import 'history.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    BuyTicketPage(),
    HistoryPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        toolbarHeight: 100,
        title: Row(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 5, left: 10, right: 15),
              child: Image.asset('assets/images/logo.png', height: 60),
            ),
            Column(
              children: const [
                SizedBox(height: 5),
                Text(
                  'Danao Terminal Operations',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  'Kapunungan Ticketing System',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(133, 14, 13, 13),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      body: _pages[_selectedIndex], // 👈 THIS WAS MISSING

      bottomNavigationBar: SizedBox(
        height: 80,
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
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
