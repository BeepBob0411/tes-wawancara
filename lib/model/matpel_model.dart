class Matpel {

  int? idMatpel;
  String namaMatpel;

  Matpel({
    this.idMatpel,
    required this.namaMatpel
  });

  // untuk insert ke database
  Map<String, dynamic> toMap() {
    return {
      "id_matpel": idMatpel,
      "nama_matpel": namaMatpel
    };
  }
  factory Matpel.fromMap(Map<String, dynamic> map) {
    return Matpel(
      idMatpel: map['id_matpe'],
      namaMatpel: map['nama_matpel'],
    );
  }

}