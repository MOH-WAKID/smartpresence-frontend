import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/data_siswa_page.dart';
import 'pages/absensi_page.dart';
import 'pages/laporan_page.dart';

void main() => runApp(SmartPresenceApp());

class SmartPresenceApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Presence',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final _pages = [DashboardPage(), DataSiswaPage(), AbsensiPage(), LaporanPage()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Data Siswa'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Absensi'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Laporan'),
        ],
      ),
    );
  }
}