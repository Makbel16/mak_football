import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool crowdSound = true;
  bool menuSounds = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Crowd Sounds'),
            value: crowdSound,
            onChanged: (v) => setState(() => crowdSound = v),
          ),
          SwitchListTile(
            title: const Text('Menu Sounds'),
            value: menuSounds,
            onChanged: (v) => setState(() => menuSounds = v),
          ),
          const ListTile(
            title: Text('Auto Save'),
            subtitle: Text('Enabled (SQLite + SharedPreferences integration in progress).'),
          ),
        ],
      ),
    );
  }
}
