import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/siswa.dart';
import '../services/api_service.dart';
import '../widgets/siswa_card.dart';

class DataSiswaPage extends StatefulWidget {
  @override
  _DataSiswaPageState createState() => _DataSiswaPageState();
}

class _DataSiswaPageState extends State<DataSiswaPage> {
  final ApiService api = ApiService();
  List<Siswa> siswaList = [];

  @override
  void initState() {
    super.initState();
    loadSiswa();
  }

  void loadSiswa() async {
    final data = await api.getSiswa();
    setState(() {
      siswaList = data;
    });
  }

  void deleteSiswa(int id) async {
    bool confirm = await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Konfirmasi'),
        content: Text('Apakah Anda yakin ingin menghapus siswa ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text('Hapus')),
        ],
      ),
    );
    if (confirm) {
      setState(() {
        siswaList.removeWhere((s) => s.id == id);
      });
      // Panggil API delete di backend
    }
  }

  void openSiswaForm({Siswa? siswa}) async {
    final result = await showDialog<Siswa>(
      context: context,
      builder: (_) => SiswaFormDialog(siswa: siswa),
    );
    if (result != null) {
      setState(() {
        if (siswa == null) {
          siswaList.add(result); // Tambah
        } else {
          int index = siswaList.indexWhere((s) => s.id == siswa.id);
          siswaList[index] = result; // Edit
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Data Siswa'),
        backgroundColor: Colors.indigo,
        elevation: 2,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: siswaList.isEmpty
            ? Center(child: Text('Belum ada data siswa', style: TextStyle(fontSize: 18)))
            : ListView.builder(
                itemCount: siswaList.length,
                itemBuilder: (context, index) {
                  final siswa = siswaList[index];
                  return SiswaCard(
                    siswa: siswa,
                    onEdit: () => openSiswaForm(siswa: siswa),
                    onDelete: () => deleteSiswa(siswa.id!),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => openSiswaForm(),
        child: Icon(Icons.add),
        backgroundColor: Colors.indigo,
      ),
    );
  }
}

// ---------------- Siswa Form Dialog ----------------
class SiswaFormDialog extends StatefulWidget {
  final Siswa? siswa;
  SiswaFormDialog({this.siswa});

  @override
  _SiswaFormDialogState createState() => _SiswaFormDialogState();
}

class _SiswaFormDialogState extends State<SiswaFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _kelasController;
  File? _imageFile;
  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.siswa?.nama ?? '');
    _kelasController = TextEditingController(text: widget.siswa?.kelas ?? '');
  }

  Future pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.siswa == null ? 'Tambah Siswa' : 'Edit Siswa'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: _imageFile != null
                      ? FileImage(_imageFile!)
                      : (widget.siswa != null ? NetworkImage(widget.siswa!.fotoUrl) as ImageProvider : null),
                  child: _imageFile == null && widget.siswa == null
                      ? Icon(Icons.add_a_photo, size: 40, color: Colors.white70)
                      : null,
                ),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(labelText: 'Nama', border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? 'Nama wajib diisi' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _kelasController,
                decoration: InputDecoration(labelText: 'Kelas', border: OutlineInputBorder()),
                validator: (value) => value!.isEmpty ? 'Kelas wajib diisi' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Batal')),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final newSiswa = Siswa(
                id: widget.siswa?.id ?? DateTime.now().millisecondsSinceEpoch,
                nama: _namaController.text,
                kelas: _kelasController.text,
                fotoUrl: _imageFile != null ? _imageFile!.path : (widget.siswa?.fotoUrl ?? ''),
              );
              Navigator.pop(context, newSiswa);
            }
          },
          child: Text(widget.siswa == null ? 'Tambah' : 'Simpan'),
        ),
      ],
    );
  }
}