class Siswa {
  int? id;
  String nama;
  String kelas;
  String fotoUrl;

  Siswa({this.id, required this.nama, required this.kelas, required this.fotoUrl});

  factory Siswa.fromJson(Map<String, dynamic> json) => Siswa(
        id: json['id'],
        nama: json['nama'],
        kelas: json['kelas'],
        fotoUrl: json['fotoUrl'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'nama': nama,
        'kelas': kelas,
        'fotoUrl': fotoUrl,
      };
}
