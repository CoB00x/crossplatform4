import 'package:flutter/material.dart';

class ColumnScreen extends StatefulWidget {
  @override
  _DoctorsScreenState createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<ColumnScreen> {
  final List<String> _doctors = [
    'Иванов А.П. - Кардиолог',
    'Петрова М.С. - Терапевт',
    'Сидоров В.К. - Хирург',
  ];

  final _nameController = TextEditingController();
  final _specialtyController = TextEditingController();

  void _addDoctor() {
    if (_nameController.text.isNotEmpty && _specialtyController.text.isNotEmpty) {
      setState(() {
        _doctors.add('${_nameController.text} - ${_specialtyController.text}');
        _nameController.clear();
        _specialtyController.clear();
      });
    }
  }

  void _removeDoctor(int index) {
    setState(() {
      _doctors.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Список врачей - Column'),
        backgroundColor: Colors.blue[800],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'ФИО врача',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: _specialtyController,
                      decoration: InputDecoration(
                        labelText: 'Специальность',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _addDoctor,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.person_add),
                          SizedBox(width: 8),
                          Text('Добавить врача'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Список врачей
            Text(
              'Врачи клиники:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            Expanded(
              child: _doctors.isEmpty
                  ? Center(
                child: Text(
                  'Нет врачей в списке',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
                  : SingleChildScrollView(
                child: Column(
                  children: List.generate(_doctors.length, (index) {
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 5),
                      color: Colors.blue[50],
                      child: ListTile(
                        leading: Icon(Icons.medical_services, color: Colors.blue),
                        title: Text(
                          _doctors[index].split(' - ')[0],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(_doctors[index].split(' - ')[1]),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removeDoctor(index),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}