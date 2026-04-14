import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SettingsPage(),
    );
  }
}

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool sound = false;
  bool autoSave = false;
  double volume = 0.5;
  int highScore = 3500;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // 🔄 Load dữ liệu
  void loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      sound = prefs.getBool('sound') ?? false;
      autoSave = prefs.getBool('autoSave') ?? false;
      volume = prefs.getDouble('volume') ?? 0.5;
      highScore = prefs.getInt('highScore') ?? 3500;
    });
  }

  // 💾 Lưu dữ liệu
  void saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sound', sound);
    await prefs.setBool('autoSave', autoSave);
    await prefs.setDouble('volume', volume);
    await prefs.setInt('highScore', highScore);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cấu hình game đố vui"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Âm thanh
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Âm thanh"),
                Checkbox(
                  value: sound,
                  onChanged: (value) {
                    setState(() {
                      sound = value!;
                      saveData();
                    });
                  },
                )
              ],
            ),

            // Điểm cao nhất
            Text("Điểm cao nhất: $highScore"),

            SizedBox(height: 20),

            // Tự động lưu
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Tự động lưu game"),
                Checkbox(
                  value: autoSave,
                  onChanged: (value) {
                    setState(() {
                      autoSave = value!;
                      saveData();
                    });
                  },
                )
              ],
            ),

            SizedBox(height: 20),

            // Volume
            Text("Volume"),
            Slider(
              value: volume,
              min: 0,
              max: 1,
              onChanged: (value) {
                setState(() {
                  volume = value;
                  saveData();
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}