import 'package:flutter/material.dart';
import 'package:pr4/screens/column_screen.dart';
import 'package:pr4/screens/listview_screen.dart';
import 'package:pr4/screens/separated_screen.dart';

void main() {
  runApp(MedicalCenterApp());
}

class MedicalCenterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Медицинский Центр',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Медицинский Центр'),
        backgroundColor: Colors.blue[800],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildNavigationButton(
              context,
              'Список врачей',
              ColumnScreen(),
              Colors.blue,
            ),
            SizedBox(height: 20),
            _buildNavigationButton(
              context,
              'Список пациентов',
              ListviewScreen(),
              Colors.green,
            ),
            SizedBox(height: 20),
            _buildNavigationButton(
              context,
              'Список записей',
              SeparatedScreen(),
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButton(
      BuildContext context, String title, Widget screen, Color color) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
      ),
      child: Text(title, style: TextStyle(fontSize: 18, color: Colors.white)),
    );
  }
}