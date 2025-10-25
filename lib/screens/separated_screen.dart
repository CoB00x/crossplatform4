import 'package:flutter/material.dart';

class SeparatedScreen extends StatefulWidget {
  @override
  _AppointmentsScreenState createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<SeparatedScreen> {
  List<String> _appointments = [
    '15:00 - Иванов А.П. - Смирнов Иван - Кардиология',
    '16:30 - Петрова М.С. - Козлова Анна - Консультация',
    '09:00 - Сидоров В.К. - Петров Дмитрий - Осмотр',
    '11:15 - Иванов А.П. - Орлова Елена - Диагностика',
    '14:00 - Петрова М.С. - Смирнов Иван - Повторный прием',
  ];

  final _timeController = TextEditingController();
  final _doctorController = TextEditingController();
  final _patientController = TextEditingController();
  final _purposeController = TextEditingController();

  void _addAppointment() {
    if (_timeController.text.isNotEmpty &&
        _doctorController.text.isNotEmpty &&
        _patientController.text.isNotEmpty &&
        _purposeController.text.isNotEmpty) {
      setState(() {
        _appointments.add('${_timeController.text} - ${_doctorController.text} - ${_patientController.text} - ${_purposeController.text}');
        _timeController.clear();
        _doctorController.clear();
        _patientController.clear();
        _purposeController.clear();
      });
    }
  }

  void _removeAppointment(int index) {
    setState(() {
      _appointments.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Список записей - ListView.separated'),
        backgroundColor: Colors.orange[800],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              color: Colors.orange[50],
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Новая запись',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _timeController,
                            decoration: InputDecoration(
                              labelText: 'Время',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _doctorController,
                            decoration: InputDecoration(
                              labelText: 'Врач',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _patientController,
                            decoration: InputDecoration(
                              labelText: 'Пациент',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _purposeController,
                            decoration: InputDecoration(
                              labelText: 'Цель визита',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _addAppointment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.calendar_today),
                          SizedBox(width: 8),
                          Text('Добавить запись'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            Expanded(
              child: _appointments.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calendar_today, size: 64, color: Colors.grey),
                    SizedBox(height: 10),
                    Text(
                      'Нет записей на сегодня',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              )
                  : ListView.separated(
                itemCount: _appointments.length,
                separatorBuilder: (context, index) => Divider(
                  color: Colors.orange[300],
                  thickness: 1,
                ),
                itemBuilder: (context, index) {
                  final parts = _appointments[index].split(' - ');
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                      leading: Icon(
                        Icons.access_time,
                        color: Colors.orange[700],
                        size: 30,
                      ),
                      title: Text(
                        '${parts[0]} - ${parts[1]}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Пациент: ${parts[2]}'),
                          Text('Цель: ${parts[3]}'),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.event_available, color: Colors.green),
                          SizedBox(width: 10),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _removeAppointment(index),
                          ),
                        ],
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}