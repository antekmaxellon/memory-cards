import 'package:flutter/material.dart';
import 'package:memory_cards/screens/home_screen.dart';
import 'package:pinput/pinput.dart';
import 'package:memory_cards/utils/colors.dart';

import '../utils/pin_service.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {

  final pinController = TextEditingController();

  @override
  void dispose() {
    pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Enter PIN to Unlock", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            Pinput(
              controller: pinController,
              autofocus: true,
              length: 4,
              obscureText: true,
              onCompleted: (enteredPin) async {
                String? savedPin = await PinService.getPin();

                if (enteredPin == savedPin) {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
                } else {

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Incorrect PIN!", style: TextStyle(color: Theme.of(context).colorScheme.onError),), backgroundColor: Colors.red),
                  );
                }
                pinController.clear();
              },
            ),
          ],
        ),
      ),
    );
  }
}