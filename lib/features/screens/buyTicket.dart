import 'dart:async';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class BuyTicketPage extends StatefulWidget {
  const BuyTicketPage({super.key});

  @override
  State<BuyTicketPage> createState() => _BuyTicketPageState();
}

class _BuyTicketPageState extends State<BuyTicketPage> {
  final _plateCtrl = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _plateCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitTicket() async {
    final digits = _plateCtrl.text.trim();
    if (digits.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the 4-digit plate number.'),
        ),
      );
      return;
    }
    if (digits.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Plate number must be exactly 4 digits.'),
        ),
      );
      return;
    }
    final plate = 'DC-$digits';

    if (_isSubmitting) {
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final db = FirebaseDatabase.instance.ref();
      final now = DateTime.now();
      final date = DateFormat('yyyy-MM-dd').format(now);
      final time = DateFormat('hh:mm:ss a').format(now);

      // Keep transactions small to avoid long retries/timeouts on large roots.
      final nextPlateTxn = await db.child('Kapunungan/Count/lastPlateNum').runTransaction(
        (currentData) {
          final current = (currentData as num?)?.toInt() ?? 0;
          return Transaction.success(current + 1);
        },
      ).timeout(
        const Duration(seconds: 8),
        onTimeout: () => throw TimeoutException('Plate number counter timed out.'),
      );

      if (!nextPlateTxn.committed) {
        throw Exception('Could not reserve plate number.');
      }

      final nextIndex = ((nextPlateTxn.snapshot.value as num?)?.toInt() ?? 0);
      final plateKey = 'platenum$nextIndex';

      await db.child('Kapunungan/plateNum/$plateKey').set({
        'plateNum': plate,
        'date': date,
        'time': time,
      }).timeout(
        const Duration(seconds: 8),
        onTimeout: () => throw TimeoutException('Saving plate entry timed out.'),
      );

      await db.child('Kapunungan/Count').runTransaction((currentData) {
        final countMap = (currentData as Map?)?.map(
              (key, value) => MapEntry(key.toString(), value),
            ) ??
            <String, dynamic>{};
        final currentTickets = (countMap['tickets'] as num?)?.toInt() ?? 0;
        final newTickets = currentTickets + 1;
        countMap['tickets'] = newTickets;
        countMap['revenue'] = newTickets * 3;
        return Transaction.success(countMap);
      }).timeout(
        const Duration(seconds: 8),
        onTimeout: () => throw TimeoutException('Updating ticket count and revenue timed out.'),
      );

      if (!mounted) {
        return;
      }

      _plateCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ticket bought successfully.'),
          backgroundColor: Colors.green,
        ),
      );
    } on TimeoutException {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Request timed out. Check internet/Firebase rules and try again.'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to buy ticket: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isSmall = w < 360;

    final pad = isSmall ? 14.0 : 18.0;

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(pad),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(isSmall ? 16 : 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Buy Ticket',
                        style: TextStyle(
                          fontSize: isSmall ? 24 : 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Enter the Plate Number',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color.fromARGB(255, 124, 123, 123),
                        ),
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        'Plate Number:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 10),

                      TextField(
                        controller: _plateCtrl,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Plate Number',
                          hintText: '0123',
                          prefixText: 'DC-',
                        ),
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 14),

                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: _isSubmitting ? null : _submitTicket,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            child: _isSubmitting
                                ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Theme.of(context).colorScheme.onPrimary,
                                      ),
                                    ),
                                  )
                                : Text(
                                    'Submit',
                                    style: TextStyle(fontSize: isSmall ? 16 : 18),
                                  ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      const Text(
                        'Instructions:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),

                      const _Bullet(text: 'Enter 4-digit plate number'),
                      const SizedBox(height: 8),
                      const _Bullet(text: 'Tap the button to submit the ticket'),
                      const SizedBox(height: 8),
                      const _Bullet(text: 'DC- is added automatically'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('* ', style: TextStyle(color: Colors.grey)),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
