// TODO Implement this library.
import 'package:flutter/material.dart';

class HelplineScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Helpline'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Emergency Helpline Numbers:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.local_hospital, color: Colors.red),
                title: const Text('Medical Emergency'),
                subtitle: const Text('Call 102'),
                onTap: () {},
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.support_agent, color: Colors.blue),
                title: const Text('Mental Health Support'),
                subtitle: const Text('Call 1800-XYZ-ABC'),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
