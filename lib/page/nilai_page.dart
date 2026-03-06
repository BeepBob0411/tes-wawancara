import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class NilaiPage extends StatefulWidget{
  @override
  _NilaiPageState createState()=>_NilaiPageState();
}

class _NilaiPageState extends State<NilaiPage>{
  List<Map<String,dynamic>> siswaList=[];
  List<Map<String,dynamic>> ujianList=[];
  List<Map<String,dynamic>> nilaiList=[];
  int? selectedSiswa;
  int? selectedUjian;
  final nilaiController=TextEditingController();

  @override
  void initState(){
    super.initState();
    loadData();
  }

  void loadData() async{
    final siswa=await DbHelper().getAllSiswa();
    final ujian=await DbHelper().getAllUjian();
    final nilai=await DbHelper().getAllNilai();
    setState((){siswaList=siswa;ujianList=ujian;nilaiList=nilai;});
  }

  void simpan() async{
    if(selectedSiswa==null||selectedUjian==null||nilaiController.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Lengkapi semua data")));
      return;
    }
    await DbHelper().insertNilai({
      "id_siswa":selectedSiswa,
      "id_ujian":selectedUjian,
      "nilai":int.parse(nilaiController.text)
    });
    nilaiController.clear();
    selectedSiswa=null;
    selectedUjian=null;
    loadData();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title:Text("Input Nilai")),
      body:Padding(
        padding:EdgeInsets.all(16),
        child:Column(
          children:[
            DropdownButtonFormField<int>(
              hint:Text("Pilih Siswa"),
              value:selectedSiswa,
              items:siswaList.map<DropdownMenuItem<int>>((e){
                return DropdownMenuItem<int>(
                  value:e['id_siswa'],
                  child:Text(e['nama_siswa']),
                );
              }).toList(),
              onChanged:(value){setState((){selectedSiswa=value;});},
            ),
            SizedBox(height:10),
            DropdownButtonFormField<int>(
              hint:Text("Pilih Ujian"),
              value:selectedUjian,
              items:ujianList.map<DropdownMenuItem<int>>((e){
                return DropdownMenuItem<int>(
                  value:e['id_ujian'],
                  child:Text(e['nama_ujian']),
                );
              }).toList(),
              onChanged:(value){setState((){selectedUjian=value;});},
            ),
            SizedBox(height:10),
            TextField(
              controller:nilaiController,
              decoration:InputDecoration(labelText:"Nilai",border:OutlineInputBorder()),
              keyboardType:TextInputType.number,
            ),
            SizedBox(height:10),
            ElevatedButton(onPressed:simpan,child:Text("Simpan")),
            SizedBox(height:20),
            Expanded(
              child:ListView.builder(
                itemCount:nilaiList.length,
                itemBuilder:(context,index){
                  final data=nilaiList[index];
                  return ListTile(
                    title:Text(data['nama_siswa']??""),
                    subtitle:Text("${data['nama_ujian']} | Nilai: ${data['nilai']} | ${data['status']}"),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}