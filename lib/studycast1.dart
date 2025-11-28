import 'package:flutter/material.dart';

class StudyCast1 extends StatefulWidget {
  const StudyCast1({super.key});

  @override
  State<StudyCast1> createState() => _StudyCast1State();
}

class _StudyCast1State extends State<StudyCast1> {
  bool isWifiOn = false;
  int selectedNotif = 1; 
  bool micAccess = false;
  bool locationAccess = false;
  bool cameraAccess = false;

  String? nilaiTerpilih;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [

          Text(
            "Tonggle",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          SwitchListTile(
            title: Text("Wi-Fi"),
            subtitle: Text(isWifiOn ? "Wi-Fi is ON" : "Wi-Fi is OFF"),
            value: isWifiOn,
            onChanged: (value) {
              setState(() {
                isWifiOn = value;
              });
            },
          ),

          Divider(),

          Text(
            "Notification Settings",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          RadioListTile(
            title: Text("Allow Notifications"),
            value: 1,
            groupValue: selectedNotif,
            onChanged: (value) {
              setState(() {
                selectedNotif = value!;
              });
            },
          ),

          RadioListTile(
            title: Text("Disable Notifications"),
            value: 2,
            groupValue: selectedNotif,
            onChanged: (value) {
              setState(() {
                selectedNotif = value!;
              });
            },
          ),

          Divider(),
          

          Text(
            "Multiple Check",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          CheckboxListTile(
            title: Text("Microphone Access"),
            subtitle: Text(
              micAccess ? "Mic allowed" : "Mic blocked",
            ),
            value: micAccess,
            onChanged: (value) {
              setState(() {
                micAccess = value!;
              });
            },
          ),
          CheckboxListTile(
            title: Text("Location Access"),
            subtitle: Text(
              locationAccess ? "Location allowed" : "Location blocked",
            ),
            value: locationAccess,
            onChanged: (value) {
              setState(() {
                locationAccess = value!;
              });
            },
          ),
          CheckboxListTile(
            title: Text("Camera Access"),
            subtitle: Text(
              cameraAccess ? "Camera allowed" : "Camera blocked",
            ),
            value: cameraAccess,
            onChanged: (value) {
              setState(() {
                cameraAccess = value!;
              });
            },
          ),

          Card(
            child: ExpansionTile(
              title: Text("Nadila Oktaviana Putri"),
              subtitle: Text("Siswa SMK Wikrama Bogor"),
              childrenPadding : EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                tampilData("Gaji :", "12.000.000"),
                tampilData("Tunjangan :", "Rp 2.000.000"),
              ],
            ),
          ),

          DropdownButton(
            value: nilaiTerpilih, 
            hint: Text("Pilih Nilai"),
            items: [
              DropdownMenuItem(value: 'menu1', child: Text('Menu 1')),
              DropdownMenuItem(value: 'menu2', child: Text('Menu 2')),
            ],
            onChanged: (value) {
              setState(() {
                nilaiTerpilih = value;

                if (value == 'menu1') {
                  debugPrint('Menu 1 dipilih');
                } else if (value == 'menu2') {
                  debugPrint('Menu 2 dipilih');
                }
              });
            },
          ),
        ],
      ),
    );
  }
}

Widget tampilData(String LabelData, String Value) {
  return Padding(
    padding: EdgeInsets.all(10),
    child: Row(
      children: [
        SizedBox(width: 100, child: Text(LabelData)),
        Expanded(child: Text(Value)),
      ],
    ),
  );
} 
