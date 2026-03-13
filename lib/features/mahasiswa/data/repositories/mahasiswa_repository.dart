import 'package:dio/dio.dart';
import 'package:testinmodul/features/mahasiswa/data/models/mahasiswa_model.dart';

class MahasiswaRepository {

  final Dio _dio = Dio();

  Future<List<MahasiswaModel>> getMahasiswaList() async {

    final response = await _dio.get(
      'https://jsonplaceholder.typicode.com/comments',
      options: Options(
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    final List data = response.data;

    return data
        .map((json) => MahasiswaModel.fromJson(json))
        .toList();
  }
}