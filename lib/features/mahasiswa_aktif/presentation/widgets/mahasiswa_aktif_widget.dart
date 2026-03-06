import 'package:flutter/material.dart';
import 'package:testinmodul/features/mahasiswa_aktif/data/models/mahasiswa_aktif_model.dart';

class MahasiswaAktifListView extends StatelessWidget {

  final List<MahasiswaAktifModel> mahasiswaList;
  final VoidCallback? onRefresh;

  const MahasiswaAktifListView({
    super.key,
    required this.mahasiswaList,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {

    return RefreshIndicator(
      onRefresh: () async {
        onRefresh?.call();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mahasiswaList.length,
        itemBuilder: (context, index) {

          final mahasiswa = mahasiswaList[index];

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text(mahasiswa.nama[0]),
              ),
              title: Text(mahasiswa.nama),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("NIM : ${mahasiswa.nim}"),
                  Text("Semester : ${mahasiswa.semester}"),
                  Text(mahasiswa.jurusan),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}