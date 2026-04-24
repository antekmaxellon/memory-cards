import 'package:flutter/material.dart';
import 'package:memory_cards/screens/set_pin_screen.dart';
import '../utils/pin_service.dart';
import '../screens/lock_screen.dart';

class AppGatekeeper extends StatefulWidget {
  const AppGatekeeper({super.key});

  @override
  State<AppGatekeeper> createState() => _AppGatekeeperState();
}

class _AppGatekeeperState extends State<AppGatekeeper> {

  @override
  void initState() {
    super.initState();
    _checkSecurity();
  }

  Future<void> _checkSecurity() async {
    String? savedPin = await PinService.getPin();

    if (savedPin != null && savedPin.isNotEmpty) {
      _navigateTo(const LockScreen());
    } else {
      _navigateTo(const SetPinScreen());
    }
  }

  void _navigateTo(Widget screen) {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}