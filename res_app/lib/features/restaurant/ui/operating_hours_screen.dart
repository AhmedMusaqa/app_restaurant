import 'package:flutter/material.dart';

class OperatingHoursScreen extends StatefulWidget {
  const OperatingHoursScreen({super.key});

  @override
  State<OperatingHoursScreen> createState() => _OperatingHoursScreenState();
}

class _OperatingHoursScreenState extends State<OperatingHoursScreen> {
  final List<String> _days = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'
  ];

  // Placeholder structure for UI state
  final Map<String, Map<String, dynamic>> _hours = {};

  @override
  void initState() {
    super.initState();
    for (var day in _days) {
      _hours[day] = {
        'isOpen': true,
        'open': const TimeOfDay(hour: 9, minute: 0),
        'close': const TimeOfDay(hour: 22, minute: 0),
      };
    }
  }

  Future<void> _selectTime(String day, bool isOpenTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _hours[day]![isOpenTime ? 'open' : 'close'],
    );
    if (picked != null) {
      setState(() {
        _hours[day]![isOpenTime ? 'open' : 'close'] = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Operating Hours')),
      body: ListView.builder(
        itemCount: _days.length,
        itemBuilder: (context, index) {
          final day = _days[index];
          final config = _hours[day]!;
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text(day, style: const TextStyle(fontWeight: FontWeight.bold)),
                    value: config['isOpen'],
                    onChanged: (val) => setState(() => config['isOpen'] = val),
                  ),
                  if (config['isOpen'])
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextButton(
                          onPressed: () => _selectTime(day, true),
                          child: Text('Open: ${config['open'].format(context)}'),
                        ),
                        const Icon(Icons.arrow_forward, size: 16),
                        TextButton(
                          onPressed: () => _selectTime(day, false),
                          child: Text('Close: ${config['close'].format(context)}'),
                        ),
                      ],
                    )
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            // Integration logic for Repository update goes here
          },
          child: const Text('Save Hours'),
        ),
      ),
    );
  }
}