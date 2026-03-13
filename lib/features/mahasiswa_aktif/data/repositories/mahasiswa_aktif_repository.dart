import 'package:dio/dio.dart';
import 'package:testinmodul/features/mahasiswa_aktif/data/models/mahasiswa_aktif_model.dart';

class MahasiswaAktifRepository {

  final Dio _dio = Dio();

  Future<List<MahasiswaAktifModel>> getMahasiswaAktifList() async {

    final response = await _dio.get(
      'https://jsonplaceholder.typicode.com/posts',
      options: Options(
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    final List data = response.data;

    return data
        .map((json) => MahasiswaAktifModel.fromJson(json))
        .toList();
  }
}