import 'package:flutter/material.dart';

class TelaFrota extends StatelessWidget {
  final List<String> aeronaves = ["PR-ABC", "PT-XYZ", "PS-AEB"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: aeronaves.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 3,
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: Icon(Icons.airplanemode_active, color: Colors.orange[800], size: 40),
              title: Text(
                  "Aeronave: ${aeronaves[index]}",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)
              ),
              subtitle: Text("Status: Operacional\nToque para ver os Job Cards"),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
              isThreeLine: true,
              onTap: () {
                print("Acessando a aeronave ${aeronaves[index]}");
              },
            ),
          );
        },
      ),
    );
  }
}