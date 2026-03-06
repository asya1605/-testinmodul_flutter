import 'package:testinmodul/features/mahasiswa_aktif/data/models/mahasiswa_aktif_model.dart';

class MahasiswaAktifRepository {

  Future<List<MahasiswaAktifModel>> getMahasiswaAktifList() async {

    await Future.delayed(const Duration(seconds: 1));

    return [

      MahasiswaAktifModel(
        nama: "Marsha Adhia",
        nim: "434241005",
        semester: "4",
        jurusan: "Teknik Informatika",
      ),

      MahasiswaAktifModel(
        nama: "Cindy Tiara",
        nim: "434241037",
        semester: "4",
        jurusan: "Teknik Informatika",
      ),

      MahasiswaAktifModel(
        nama: "Fikri Mambu",
        nim: "434231037",
        semester: "6",
        jurusan: "Teknik Informatika",
      ),
    ];
  }
}

