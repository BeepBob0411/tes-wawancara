import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class LaporanPage extends StatefulWidget{
  @override
  _LaporanPageState createState()=>_LaporanPageState();
}

class _LaporanPageState extends State<LaporanPage>{
  List<Map<String,dynamic>> data=[];
  String tipeLaporan="";
  final tanggalController=TextEditingController();

  void loadUjianByTanggal() async{
    final result=await DbHelper().ujianByTanggal(tanggalController.text);
    setState((){data=result;tipeLaporan="tanggal";});
  }

  void loadPeserta() async{
    final result=await DbHelper().laporanPeserta();
    setState((){data=result;tipeLaporan="peserta";});
  }

  void loadJumlahLulus() async{
    final result=await DbHelper().jumlahLulus();
    setState((){data=result;tipeLaporan="lulus";});
  }

  void loadTidakLulus() async{
    final result=await DbHelper().siswaTidakLulus();
    setState((){data=result;tipeLaporan="tidak_lulus";});
  }

  Widget buildItem(Map<String,dynamic> item){
    if(tipeLaporan=="peserta"){
      return ListTile(
        title:Text(item['nama_ujian']),
        subtitle:Text("${item['nama_matpel']} | ${item['tanggal']} | Peserta: ${item['jumlah_peserta']}"),
      );
    }
    if(tipeLaporan=="lulus"){
      return ListTile(
        title:Text("Jumlah Siswa Lulus"),
        subtitle:Text("${item['jumlah_lulus']} siswa"),
      );
    }
    if(tipeLaporan=="tidak_lulus"){
      return ListTile(
        title:Text(item['nama_siswa']),
        subtitle:Text("Tidak lulus pada ${item['nama_matpel']}"),
      );
    }
    if(tipeLaporan=="tanggal"){
      return ListTile(
        title:Text(item['nama_ujian']),
        subtitle:Text("Tanggal: ${item['tanggal']}"),
      );
    }
    return ListTile(title:Text(item.toString()));
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title:Text("Laporan Akademik")),
      body:Column(
        children:[
          SizedBox(height:10),
          Padding(
            padding:EdgeInsets.all(10),
            child:TextField(
              controller:tanggalController,
              decoration:InputDecoration(labelText:"Filter Tanggal Ujian"),
            ),
          ),
          ElevatedButton(onPressed:loadUjianByTanggal,child:Text("Ujian Berdasarkan Tanggal")),
          ElevatedButton(onPressed:loadPeserta,child:Text("Laporan Peserta Ujian")),
          ElevatedButton(onPressed:loadJumlahLulus,child:Text("Jumlah Siswa Lulus")),
          ElevatedButton(onPressed:loadTidakLulus,child:Text("Siswa Tidak Lulus")),
          Expanded(
            child:ListView.builder(
              itemCount:data.length,
              itemBuilder:(context,index){
                return Card(child:buildItem(data[index]));
              },
            ),
          )
        ],
      ),
    );
  }
}