class Nilai {

  int? idNilai;
  int idSiswa;
  int idUjian;
  int nilai;
  String status;

  Nilai({
    this.idNilai,
    required this.idSiswa,
    required this.idUjian,
    required this.nilai,
    required this.status
  });

  Map<String,dynamic> toMap(){
    return{
      "id_nilai":idNilai,
      "id_siswa":idSiswa,
      "id_ujian":idUjian,
      "nilai":nilai,
      "status":status
    };
  }

}