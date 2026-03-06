class Matpel {

  int? idMatpel;
  String namaMatpel;

  Matpel({
    this.idMatpel,
    required this.namaMatpel
  });

  Map<String,dynamic> toMap(){
    return{
      "id_matpel":idMatpel,
      "nama_matpel":namaMatpel
    };
  }

}