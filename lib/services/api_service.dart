import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/siswa.dart';

class ApiService {
  final String baseUrl = 'https://dummy-backend.com/api';

  Future<List<Siswa>> getSiswa() async {
    final res = await http.get(Uri.parse('$baseUrl/siswa'));
    if(res.statusCode == 200){
      List jsonData = json.decode(res.body);
      return jsonData.map((e) => Siswa.fromJson(e)).toList();
    }
    return [];
  }

  Future<bool> addSiswa(Siswa siswa) async {
    final res = await http.post(
      Uri.parse('$baseUrl/siswa'),
      headers: {'Content-Type':'application/json'},
      body: json.encode(siswa.toJson())
    );
    return res.statusCode == 201;
  }

  Future<Map<String, dynamic>> scanAbsensi(String imageBase64) async {
    final res = await http.post(
      Uri.parse('$baseUrl/absensi/scan'),
      headers: {'Content-Type':'application/json'},
      body: json.encode({'image': imageBase64})
    );
    return json.decode(res.body);
  }

  Future<List<dynamic>> getLaporan() async {
    final res = await http.get(Uri.parse('$baseUrl/absensi/laporan'));
    return json.decode(res.body);
  }
}