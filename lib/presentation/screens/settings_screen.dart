import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Dark Mode",
                    style: TextStyle(
                      fontSize: 20,
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ),
                  Switch(
                    activeColor: Theme.of(context).cardColor,
                    value: _isOn,
                    onChanged: (newValue) {
                      setState(() {
                        _isOn = newValue;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Divider(),

              const SizedBox(height: 20),

              TextButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.redAccent),
                ),
                clipBehavior: Clip.antiAlias,
                onPressed: () {},
                child: Text(
                  " Delete All Saved Services ",
                  style: TextStyle(
                    fontSize: 20,
                    color: Theme.of(context).cardColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
