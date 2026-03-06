import 'package:flutter/material.dart';
import 'siswa_page.dart';
import 'matpel_page.dart';
import 'ujian_page.dart';
import 'nilai_page.dart';
import 'laporan_page.dart';

class HomePage extends StatelessWidget{
  final menuItems=[
    {"title":"Data Siswa","icon":Icons.person, "page":SiswaPage()},
    {"title":"Mata Pelajaran","icon":Icons.menu_book, "page":MatpelPage()},
    {"title":"Ujian","icon":Icons.assignment, "page":UjianPage()},
    {"title":"Input Nilai","icon":Icons.edit, "page":NilaiPage()},
    {"title":"Laporan","icon":Icons.bar_chart, "page":LaporanPage()},
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Sistem Akademik"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: menuItems.length,
          itemBuilder:(context,index){
            final item=menuItems[index];
            return Card(
              color: Colors.deepPurple[50],
              margin: EdgeInsets.symmetric(vertical:6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: Icon(item["icon"] as IconData, color: Colors.deepPurple),
                title: Text(item["title"] as String, style: TextStyle(fontWeight: FontWeight.bold)),
                trailing: Icon(Icons.arrow_forward_ios, size:16, color: Colors.deepPurple),
                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context)=>item["page"] as Widget),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}