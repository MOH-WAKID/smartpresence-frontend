import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';

class AbsensiPage extends StatefulWidget {
  @override
  _AbsensiPageState createState() => _AbsensiPageState();
}

class _AbsensiPageState extends State<AbsensiPage> {
  File? imageFile;
  String status = '';
  final picker = ImagePicker();
  final api = ApiService();

  Future pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile == null) return;

    setState(() {
      imageFile = File(pickedFile.path);
      status = "Memproses...";
    });

    final bytes = await imageFile!.readAsBytes();
    final base64Image = base64Encode(bytes);

    try {
      final result = await api.scanAbsensi(base64Image);
      setState(() {
        status = result['message'];
      });
    } catch (e) {
      setState(() {
        status = "Gagal memproses absensi.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Absensi Otomatis'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 2,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Preview gambar
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.indigo.withOpacity(0.5), width: 3),
                  image: imageFile != null
                      ? DecorationImage(
                          image: FileImage(imageFile!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: imageFile == null
                    ? Icon(Icons.camera_alt, size: 60, color: Colors.indigo[200])
                    : null,
              ),
              SizedBox(height: 30),
              // Tombol scan modern & jelas
              ElevatedButton.icon(
                onPressed: pickImage,
                icon: Icon(Icons.camera_alt, size: 28, color: Colors.white),
                label: Text(
                  'Scan Nama Siswa',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 30),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  backgroundColor: Colors.indigo[700],
                  elevation: 6,
                ),
              ),
              SizedBox(height: 30),
              // Status hasil scan
              if (status.isNotEmpty)
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  color: Colors.indigo.withOpacity(0.1),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      status,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo[800],
                      ),
                      textAlign: TextAlign.center,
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