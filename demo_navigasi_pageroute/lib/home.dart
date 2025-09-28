import 'package:flutter/material.dart';
import 'tujuan.dart';

class Home extends StatelessWidget{
  const Home ({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "ini adalah halaman home",
              style:  TextStyle(fontSize: 28),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                side: const BorderSide(width: 1.0, color: Colors.blue),
              ),
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Tujuan()),
                );
              },
              child: const Text("ke halaman tujuan",
              style:  TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}