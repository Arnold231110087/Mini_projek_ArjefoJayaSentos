class Mahasiswa {
  int? id;
  String nim;
  String nama;
  String kelas;
  String jurusan;
 
  Mahasiswa({
    this.id,
    required this.nim,
    required this.nama,
    required this.kelas,
    required this.jurusan,
  });
 
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'nim': nim,
      'nama': nama,
      'kelas': kelas,
      'jurusan': jurusan,
    };
    if (id != null) map['id'] = id;
    return map;
  }
 
  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'] as int?,
      nim: map['nim'] as String,
      nama: map['nama'] as String,
      kelas: map['kelas'] as String,
      jurusan: map['jurusan'] as String,
    );
  }
}
 