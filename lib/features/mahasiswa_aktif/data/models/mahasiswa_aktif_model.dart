class MahasiswaAktifModel {
  final String nama;
  final String nim;
  final String semester;
  final String jurusan;

  MahasiswaAktifModel({
    required this.nama,
    required this.nim,
    required this.semester,
    required this.jurusan,
  });

  factory MahasiswaAktifModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaAktifModel(
      nama: json['title'] ?? '',
      nim: json['id'].toString(),
      semester: "4",
      jurusan: "Teknik Informatika",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'nim': nim,
      'semester': semester,
      'jurusan': jurusan,
    };
  }
}