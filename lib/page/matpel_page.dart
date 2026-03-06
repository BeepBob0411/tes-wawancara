import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class MatpelPage extends StatefulWidget{
  @override
  _MatpelPageState createState()=>_MatpelPageState();
}

class _MatpelPageState extends State<MatpelPage>{
  List<Map<String,dynamic>> matpelList=[];
  final namaController=TextEditingController();

  void loadData() async{
    final data=await DbHelper().getAllMatpel();
    setState((){matpelList=data;});
  }

  void simpan() async{
    await DbHelper().insertMatpel({"nama_matpel":namaController.text});
    namaController.clear();
    loadData();
  }

  void hapus(int id) async{
    await DbHelper().deleteMatpel(id);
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
      appBar:AppBar(title:Text("Data Matpel")),
      body:Column(
        children:[
          Padding(
            padding:EdgeInsets.all(10),
            child:TextField(
              controller:namaController,
              decoration:InputDecoration(labelText:"Nama Matpel"),
            ),
          ),
          ElevatedButton(onPressed:simpan,child:Text("Simpan")),
          Expanded(
            child:ListView.builder(
              itemCount:matpelList.length,
              itemBuilder:(context,index){
                final data=matpelList[index];
                return ListTile(
                  title:Text(data['nama_matpel']),
                  trailing:IconButton(
                    icon:Icon(Icons.delete),
                    onPressed:(){hapus(data['id_matpel']);},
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