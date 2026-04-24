import 'package:flutter/material.dart';
import 'package:memory_cards/utils/colors.dart';
import 'package:memory_cards/widgets/app_gate_keeper.dart';
import '../utils/notification_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _reminderEnabled = false;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 20, minute: 0);

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final service = NotificationService.instance;
    final enabled = await service.isReminderEnabled();
    final time = await service.getReminderTime();
    setState(() {
      _reminderEnabled = enabled;
      _reminderTime = TimeOfDay(hour: time.hour, minute: time.minute);
    });
  }

  void _toggleReminder(bool enabled) async {
    if (enabled) {
      final granted = await NotificationService.instance.requestPermissions();

      if (granted) {
        setState(() => _reminderEnabled = true);
        await NotificationService.instance.scheduleReminder(
          _reminderTime.hour,
          _reminderTime.minute,
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                "Notification permissions are required for reminders.",
              ),
            ),
          );
        }
        setState(() => _reminderEnabled = false);
      }
    } else {
      setState(() => _reminderEnabled = false);
      await NotificationService.instance.cancelReminder();
    }
  }

  Future<void> _toggleDarkMode(bool enabled) async {
    themeNotifier.value = enabled ? ThemeMode.dark : ThemeMode.light;

    await ThemePersistence.saveTheme(enabled);
    setState(() {});
  }

  Future<void> _setReminder() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );

    if (picked != null && picked != _reminderTime) {
      setState(() {
        _reminderTime = picked;
      });

      if (_reminderEnabled) {
        await NotificationService.instance.scheduleReminder(
          picked.hour,
          picked.minute,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: context.primaryColor.withValues(alpha: 0.5),
                width: 1.5,
              ),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.arrow_back, size: 20),
              color: context.primaryColor,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Card(
                  color: context.surfaceColor.withValues(alpha: 0.9),
                  child: SwitchListTile(
                    value: _reminderEnabled,
                    onChanged: _toggleReminder,
                    title: Text(
                      "Daily reminder",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      _reminderEnabled
                          ? "Reminder set for ${_reminderTime.format(context)}"
                          : "Off",
                      style: TextStyle(color: context.secondaryColor),
                    ),
                    activeTrackColor: context.primaryColor,
                    inactiveTrackColor: context.surfaceColor,
                    activeThumbColor: context.surfaceColor,
                    inactiveThumbColor: context.primaryColor,

                    trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((
                      states,
                    ) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.transparent;
                      }
                      return context.primaryColor;
                    }),
                  ),
                ),
                if (_reminderEnabled)
                  Card(
                    color: context.primaryColor,
                    child: ListTile(
                      onTap: _setReminder,
                      titleAlignment: ListTileTitleAlignment.center,
                      title: Icon(
                        Icons.notification_add,
                        color: context.surfaceColor,
                      ),
                    ),
                  ),
                SizedBox(height: 10),
                Divider(color: context.secondaryColor, indent: 80, endIndent: 80),
                SizedBox(height: 10),
                Card(
                  color: context.surfaceColor.withValues(alpha: 0.9),
                  child: SwitchListTile(
                    value: themeNotifier.value == ThemeMode.dark,
                    onChanged: _toggleDarkMode,
                    title: Text(
                      "Dark mode",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      themeNotifier.value == ThemeMode.dark
                          ? "Turned on"
                          : "Turned off",
                      style: TextStyle(color: context.secondaryColor),
                    ),
                    activeTrackColor: context.primaryColor,
                    inactiveTrackColor: context.surfaceColor,
                    activeThumbColor: context.surfaceColor,
                    inactiveThumbColor: context.primaryColor,
                    trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((
                      states,
                    ) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.transparent;
                      }
                      return context.primaryColor;
                    }),
                  ),
                ),
              ],
            ),
            Card(
              color: context.primaryColor,
              child: ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AppGatekeeper()),
                  );
                },
                titleAlignment: ListTileTitleAlignment.center,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout, color: context.surfaceColor),
                    SizedBox(width: 8,),
                    Text("Logout", style: TextStyle(color: context.surfaceColor, fontWeight: FontWeight.bold),)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
