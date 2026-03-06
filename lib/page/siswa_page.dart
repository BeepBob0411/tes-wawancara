import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class SiswaPage extends StatefulWidget{
  @override
  _SiswaPageState createState()=>_SiswaPageState();
}

class _SiswaPageState extends State<SiswaPage>{
  List<Map<String,dynamic>> siswa=[];
  final nisController=TextEditingController();
  final namaController=TextEditingController();
  final kelasController=TextEditingController();

  void loadData() async{
    final data=await DbHelper().getAllSiswa();
    setState((){siswa=data;});
  }

  void tambahSiswa() async{
    await DbHelper().insertSiswa({
      "nis":nisController.text,
      "nama_siswa":namaController.text,
      "kelas":kelasController.text
    });
    nisController.clear();
    namaController.clear();
    kelasController.clear();
    loadData();
  }

  void hapusSiswa(int id) async{
    await DbHelper().deleteSiswa(id);
    loadData();
  }

  @override
  void initState(){
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title:Text("Data Siswa")),
      body:Column(
        children:[
          Padding(
            padding:EdgeInsets.all(10),
            child:Column(
              children:[
                TextField(controller:nisController,decoration:InputDecoration(labelText:"NIS")),
                TextField(controller:namaController,decoration:InputDecoration(labelText:"Nama Siswa")),
                TextField(controller:kelasController,decoration:InputDecoration(labelText:"Kelas")),
                SizedBox(height:10),
                ElevatedButton(onPressed:tambahSiswa,child:Text("Tambah Siswa"))
              ],
            ),
          ),
          Expanded(
            child:ListView.builder(
              itemCount:siswa.length,
              itemBuilder:(context,index){
                final data=siswa[index];
                return ListTile(
                  title:Text(data['nama_siswa']),
                  subtitle:Text("Kelas: ${data['kelas']}"),
                  trailing:IconButton(
                    icon:Icon(Icons.delete),
                    onPressed:(){hapusSiswa(data['id_siswa']);},
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}