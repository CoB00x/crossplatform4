import 'package:flutter/material.dart';

class ListviewScreen extends StatefulWidget {
  @override
  _PatientsScreenState createState() => _PatientsScreenState();
}

class _PatientsScreenState extends State<ListviewScreen> {
  final List<String> _patients = [
    'Смирнов Иван - 35 лет - Гипертония',
    'Козлова Анна - 28 лет - ОРВИ',
    'Петров Дмитрий - 45 лет - Диабет',
    'Орлова Елена - 32 лет - Мигрень',
  ];

  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _diagnosisController = TextEditingController();

  void _addPatient() {
    if (_nameController.text.isNotEmpty &&
        _ageController.text.isNotEmpty &&
        _diagnosisController.text.isNotEmpty) {
      setState(() {
        _patients.add('${_nameController.text} - ${_ageController.text} лет - ${_diagnosisController.text}');
        _nameController.clear();
        _ageController.clear();
        _diagnosisController.clear();
      });
    }
  }

  void _removePatient(int index) {
    setState(() {
      _patients.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Список пациентов - ListView'),
        backgroundColor: Colors.green[800],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Форма добавления пациента
            Card(
              color: Colors.green[50],
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Новый пациент',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'ФИО пациента',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: TextField(
                            controller: _ageController,
                            decoration: InputDecoration(
                              labelText: 'Возраст',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          flex: 3,
                          child: TextField(
                            controller: _diagnosisController,
                            decoration: InputDecoration(
                              labelText: 'Диагноз',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _addPatient,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.person_add),
                          SizedBox(width: 8),
                          Text('Добавить пациента'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Список пациентов
            Expanded(
              child: _patients.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.sick, size: 64, color: Colors.grey),
                    SizedBox(height: 10),
                    Text(
                      'Нет пациентов в списке',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              )
                  : ListView.builder(
                itemCount: _patients.length,
                itemBuilder: (context, index) {
                  final parts = _patients[index].split(' - ');
                  return Dismissible(
                    key: Key(_patients[index] + index.toString()),
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.only(right: 20),
                      child: Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (direction) => _removePatient(index),
                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.green,
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        title: Text(
                          parts[0],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Возраст: ${parts[1]}'),
                            Text('Диагноз: ${parts[2]}'),
                          ],
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removePatient(index),
                        ),
                      ),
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