import 'package:flutter/material.dart';
import '../models/siswa.dart';
import 'dart:io';

class SiswaCard extends StatelessWidget {
  final Siswa siswa;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const SiswaCard({required this.siswa, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(siswa.fotoUrl),
          radius: 28,
        ),
        title: Text(siswa.nama, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Kelas: ${siswa.kelas}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: Icon(Icons.edit, color: Colors.orange), onPressed: onEdit),
            IconButton(icon: Icon(Icons.delete, color: Colors.red), onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}