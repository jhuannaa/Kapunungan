import 'package:flutter/material.dart';

class BuyTicketPage extends StatefulWidget {
  const BuyTicketPage({super.key});

  @override
  State<BuyTicketPage> createState() => _BuyTicketPageState();
}

class _BuyTicketPageState extends State<BuyTicketPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 216, 223, 230),
      child: Center(
        child: Container(
          width: 350,
          height: 600,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 253, 253, 253),
            borderRadius: BorderRadius.circular(15),
          ),

          padding: const EdgeInsets.all(30),
          //content inside the container
          child: Column(
            children: [
              SizedBox(height: 20),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'Buy Ticket',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ),

              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'Enter the Plate Number',
                  style: TextStyle(fontSize: 16, 
                  color: const Color.fromARGB(255, 124, 123, 123)),
                ),
              ),

              SizedBox(height: 30),
              Container(
                alignment: Alignment.topLeft,
                child:
              Text('Plate Number:', style: TextStyle(fontSize: 16, color: Colors.black,
               fontWeight: FontWeight.bold),),
              ),
              SizedBox(
                width: 300,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'EG: DC-0123',
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 25, // height
                      horizontal: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                width: 300,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle button press
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 9, 65, 110),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 25,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text(
                    'Submit',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              SizedBox(height: 50),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'Instructions:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ',
                       style: TextStyle(color: Colors.grey),),
                      Expanded(child: Text('Enter Plate Number',
                       style: TextStyle(color: Colors.grey))),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ',
                       style: TextStyle(color: Colors.grey),),
                      Expanded(
                        child: Text('Tap the Button to submit the ticket',
                         style: TextStyle(color: Colors.grey),),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', 
                       style: TextStyle(color: Colors.grey),),
                      Expanded(
                        child: Text('Plate number automatically capitalized',
                        style: TextStyle(color: Colors.grey),),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
