class Siswa {
  int? idSiswa;
  String namaSiswa;
  String kelas;

  Siswa({
    this.idSiswa,
    required this.namaSiswa,
    required this.kelas
  });

  Map<String, dynamic> toMap() {
    return {
      "id_siswa": idSiswa,
      "nama_siswa": namaSiswa,
      "kelas": kelas
    };
  }

  factory Siswa.fromMap(Map<String, dynamic> map) {
    return Siswa(
        idSiswa: map["id_siswa"],
        namaSiswa: map["nama_siswa"],
        kelas: map["kelas"]
    );
  }
}