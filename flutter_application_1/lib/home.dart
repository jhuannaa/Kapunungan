import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'history.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 216, 223, 230),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              margin: const EdgeInsets.only(top: 30),
              width: 350,
              height: 250,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 253, 253, 253),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                //main
                children: [
                  Container(
                    margin: const EdgeInsets.only(
                      top: 20,
                      left: 20,
                      bottom: 20,
                    ),

                    child: Row(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          width: 60,
                          height: 60,
                          margin: const EdgeInsets.only(right: 10),
                          decoration: const BoxDecoration(
                            color: Color.fromARGB(255, 9, 65, 110),
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            'S1',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10), // optional spacing
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Welcome Back',
                              style: TextStyle(
                                fontSize: 23,
                                color: Color.fromARGB(255, 83, 83, 83),
                              ),
                            ),
                            Text(
                              'Staff 1',
                              style: TextStyle(
                                fontSize: 25,
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: 300,
                    height: 1,
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: const Color.fromARGB(255, 206, 196, 196),
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                  //boxes
                  Container(
                    width: 320,
                    alignment: Alignment.center,
                    child: Row(
                      children: [
                        Container(
                          width: 150,
                          height: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            color: const Color.fromARGB(
                              255,
                              208,
                              207,
                              223,
                            ).withOpacity(0.2),
                          ),

                          child: Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                  top: 10,
                                  left: 10,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.blue.withOpacity(0.12),
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Icon(
                                        LucideIcons.ticket,
                                        size: 25,
                                        color: const Color.fromARGB(
                                          255,
                                          66,
                                          32,
                                          161,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      'Tickets',
                                      style: TextStyle(
                                        fontSize: 20,
                                        color: const Color.fromARGB(
                                          255,
                                          66,
                                          32,
                                          161,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '3',
                                style: TextStyle(
                                  fontSize: 28,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: 10),
                        Container(
                          width: 155,
                          height: 100,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(
                              255,
                              208,
                              207,
                              223,
                            ).withOpacity(0.2),

                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: Color.fromARGB(
                                255,
                                208,
                                207,
                                223,
                              ).withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                  top: 10,
                                  left: 10,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.blue.withOpacity(0.12),
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: Icon(
                                        LucideIcons.handCoins,
                                        size: 25,
                                        color: const Color.fromARGB(
                                          255,
                                          66,
                                          32,
                                          161,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      'Earnings',
                                      style: TextStyle(
                                        fontSize: 20,
                                        color: const Color.fromARGB(
                                          255,
                                          66,
                                          32,
                                          161,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '₱ 15',
                                style: TextStyle(
                                  fontSize: 28,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          //2widgets
          Container(
            margin: const EdgeInsets.only(top: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 160,
                  height: 150,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 253, 253, 253),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 30),
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 9, 65, 110),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Icon(
                            LucideIcons.plus,
                            size: 30,
                            color: const Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                      ),

                      SizedBox(height: 10),
                      Text(
                        'Buy Ticket',
                        style: TextStyle(
                          fontSize: 20,
                          color: Color.fromARGB(255, 9, 65, 110),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 30),
                Container(
                  width: 160,
                  height: 150,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 253, 253, 253),
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 30),
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 9, 65, 110),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Icon(
                            LucideIcons.history,
                            size: 30,
                            color: const Color.fromARGB(255, 255, 255, 255),
                          ),
                        ),
                      ),

                      SizedBox(height: 10),
                      Text(
                        'History',
                        style: TextStyle(
                          fontSize: 20,
                          color: Color.fromARGB(255, 9, 65, 110),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          //3rd widget column
          Container(
            margin: const EdgeInsets.only(top: 20),
            width: 350,
            height: 240,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  child: Column(
                    children: [
                      Container(
                        alignment: Alignment.topLeft,
                        margin: const EdgeInsets.only(left: 20),
                        child: Row(
                          children: [
                            Text(
                              'Recent History',
                              style: TextStyle(
                                fontSize: 22,
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              width: 100,
                              height: 30,
                              margin: const EdgeInsets.only(right: 20),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: Text(
                                  'View All',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color.fromARGB(255, 9, 65, 110),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            TicketItem('HUUHUG', 'Feb 1, 2025 · 02:00 PM'),
                            TicketItem('ABC-1234', 'Feb 1, 2025 · 10:30 AM'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
