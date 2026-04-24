import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../utils/pin_service.dart';
import 'home_screen.dart';

class SetPinScreen extends StatelessWidget {
  const SetPinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Choose a 4-digit PIN", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Pinput(
              length: 4,
              autofocus: true,
              obscureText: true,
              onCompleted: (pin) async {
                await PinService.setPin(pin);

                if (!context.mounted) return;

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
