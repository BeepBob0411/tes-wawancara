import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class TambahSiswaPage extends StatefulWidget{
  @override
  _TambahSiswaPageState createState()=>_TambahSiswaPageState();
}

class _TambahSiswaPageState extends State<TambahSiswaPage>{
  final namaController=TextEditingController();
  final kelasController=TextEditingController();

  void simpanData() async{
    await DbHelper().insertSiswa({
      "nama_siswa":namaController.text,
      "kelas":kelasController.text
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title:Text("Tambah Siswa")),
      body:Padding(
        padding:EdgeInsets.all(20),
        child:Column(
          children:[
            TextField(controller:namaController,decoration:InputDecoration(labelText:"Nama Siswa")),
            TextField(controller:kelasController,decoration:InputDecoration(labelText:"Kelas")),
            SizedBox(height:20),
            ElevatedButton(onPressed:simpanData,child:Text("Simpan"))
          ],
        ),
      ),
    );
  }
}