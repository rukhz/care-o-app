import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/custom_button.dart';

class MedicationRemindersScreen extends StatefulWidget {
  @override
  _MedicationRemindersScreenState createState() =>
      _MedicationRemindersScreenState();
}

class _MedicationRemindersScreenState extends State<MedicationRemindersScreen> {
  final CollectionReference _medicationsRef =
      FirebaseFirestore.instance.collection('medication_reminder');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Medication Reminders',
          style: TextStyle(
              fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Color.fromARGB(255, 244, 184, 5),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _medicationsRef.orderBy('reminderTime').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                'No medication reminders added.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          var reminders = snapshot.data!.docs;

          return ListView.builder(
            itemCount: reminders.length,
            itemBuilder: (context, index) {
              var reminder = reminders[index];
              DateTime reminderTime =
                  (reminder['reminderTime'] as Timestamp).toDate();

              return Card(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(
                    reminder['medicationName'],
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "Time: ${DateFormat.jm().format(reminderTime)}\nDosage: ${reminder['dosageSchedule']}",
                    style: TextStyle(fontSize: 16),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _showEditReminderDialog(reminder),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteReminder(reminder.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddReminderDialog,
        backgroundColor: Color.fromARGB(255, 244, 184, 5),
        child: Icon(Icons.add, color: Colors.black),
        tooltip: 'Add Medication Reminder',
      ),
    );
  }

  void _deleteReminder(String docId) async {
    await _medicationsRef.doc(docId).delete();
  }

  void _showAddReminderDialog() {
    _showReminderDialog();
  }

  void _showEditReminderDialog(DocumentSnapshot reminder) {
    _showReminderDialog(reminder: reminder);
  }

  void _showReminderDialog({DocumentSnapshot? reminder}) {
    String medicationName = reminder?['medicationName'] ?? "";
    TimeOfDay selectedTime = reminder != null
        ? TimeOfDay.fromDateTime(
            (reminder['reminderTime'] as Timestamp).toDate())
        : TimeOfDay.now();
    String dosageSchedule = reminder?['dosageSchedule'] ?? "1-0-1";
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: Text(reminder == null
                  ? "Add Medication Reminder"
                  : "Edit Medication Reminder"),
              content: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      initialValue: medicationName,
                      decoration: InputDecoration(labelText: "Medication Name"),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter a medication name";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        medicationName = value;
                      },
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Text("Time: ${selectedTime.format(context)}"),
                        Spacer(),
                        TextButton(
                          onPressed: () async {
                            TimeOfDay? pickedTime = await showTimePicker(
                              context: context,
                              initialTime: selectedTime,
                            );
                            if (pickedTime != null) {
                              setStateDialog(() {
                                selectedTime = pickedTime;
                              });
                            }
                          },
                          child: Text("Select Time"),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: dosageSchedule,
                      decoration: InputDecoration(labelText: "Dosage Schedule"),
                      items: ["1-0-1", "0-1-0", "1-1-1", "0-0-1", "1-1-0"]
                          .map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setStateDialog(() {
                          dosageSchedule = newValue!;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text("Cancel", style: TextStyle(color: Colors.black)),
                ),
                CustomButton(
                  title: reminder == null ? "Add" : "Update",
                  onPressed: () => _saveReminder(medicationName, selectedTime,
                      dosageSchedule, reminder?.id),
                  color: Color.fromARGB(255, 244, 184, 5),
                  textColor: Colors.black,
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _saveReminder(String medicationName, TimeOfDay selectedTime,
      String dosageSchedule, String? docId) async {
    if (medicationName.isEmpty) return;

    DateTime now = DateTime.now();
    DateTime reminderDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    if (docId == null) {
      await _medicationsRef.add({
        'medicationName': medicationName,
        'reminderTime': Timestamp.fromDate(reminderDateTime),
        'dosageSchedule': dosageSchedule,
      });
    } else {
      await _medicationsRef.doc(docId).update({
        'medicationName': medicationName,
        'reminderTime': Timestamp.fromDate(reminderDateTime),
        'dosageSchedule': dosageSchedule,
      });
    }

    Navigator.of(context).pop();
  }
}
