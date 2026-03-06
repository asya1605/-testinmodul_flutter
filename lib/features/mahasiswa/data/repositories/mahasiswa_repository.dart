import 'package:testinmodul/features/mahasiswa/data/models/mahasiswa_model.dart';

class MahasiswaRepository {

  Future<List<MahasiswaModel>> getMahasiswaList() async {

    await Future.delayed(const Duration(seconds: 1));

    return [

      MahasiswaModel(
        nama: "Marsha Adhia",
        nim: "434241005",
        email: "marsha.ac1604@email.com",
        jurusan: "Teknik Informatika",
      ),

      MahasiswaModel(
        nama: "Cindy Tiara",
        nim: "434241037",
        email: "cindy@email.com",
        jurusan: "Teknik Informatika",
      ),

      MahasiswaModel(
        nama: "Fikri Mambu",
        nim: "434231037",
        email: "fikri@email.com",
        jurusan: "Teknik Informatika",
      ),
    ];
  }
}