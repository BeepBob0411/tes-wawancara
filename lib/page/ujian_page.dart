import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class UjianPage extends StatefulWidget {
  @override
  _UjianPageState createState() => _UjianPageState();
}

class _UjianPageState extends State<UjianPage> {
  List<Map<String, dynamic>> ujianList = [];
  List<Map<String, dynamic>> matpelList = [];

  final namaController = TextEditingController();
  final tanggalController = TextEditingController();

  int? selectedMatpel;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final ujian = await DbHelper().getAllUjian();
    final matpel = await DbHelper().getAllMatpel();

    setState(() {
      ujianList = ujian;
      matpelList = matpel;
    });
  }

  void pilihTanggal() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        tanggalController.text =
        "${picked.year}-${picked.month.toString().padLeft(2,'0')}-${picked.day.toString().padLeft(2,'0')}";
      });
    }
  }

  void simpan() async {
    if (namaController.text.isEmpty ||
        selectedMatpel == null ||
        tanggalController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Lengkapi semua data")));
      return;
    }

    await DbHelper().insertUjian({
      "nama_ujian": namaController.text,
      "id_matpel": selectedMatpel,
      "tanggal": tanggalController.text
    });

    namaController.clear();
    tanggalController.clear();
    selectedMatpel = null;

    loadData();
  }

  void hapus(int id) async {
    await DbHelper().deleteUjian(id);
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Data Ujian"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Input Nama Ujian
            TextField(
              controller: namaController,
              decoration: InputDecoration(
                labelText: "Nama Ujian",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            // Dropdown Mata Pelajaran
            DropdownButtonFormField<int>(
              hint: Text("Pilih Mata Pelajaran"),
              value: selectedMatpel,
              items: matpelList.map<DropdownMenuItem<int>>((e) {
                return DropdownMenuItem<int>(
                  value: e['id_matpel'],
                  child: Text(e['nama_matpel']),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedMatpel = value;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            // Input Tanggal
            TextField(
              controller: tanggalController,
              readOnly: true,
              onTap: pilihTanggal,
              decoration: InputDecoration(
                labelText: "Tanggal Ujian",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.calendar_today),
              ),
            ),
            SizedBox(height: 10),

            // Tombol Simpan
            ElevatedButton(
              onPressed: simpan,
              child: Text("Simpan"),
            ),
            SizedBox(height: 20),

            // List Ujian
            Expanded(
              child: ListView.builder(
                itemCount: ujianList.length,
                itemBuilder: (context, index) {
                  final data = ujianList[index];

                  // Format: Nama Ujian - Mata Pelajaran - Tanggal
                  final title =
                      "${data['nama_ujian']} - ${data['nama_matpel']} - ${data['tanggal']}";

                  return ListTile(
                    title: Text(title),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        hapus(data['id_ujian']);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}