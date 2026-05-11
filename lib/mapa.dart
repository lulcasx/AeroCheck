import 'package:flutter/material.dart';

class TelaMapa extends StatelessWidget {
   final Map<String, dynamic> aeronave;
  TelaMapa({required this.aeronave});
  
  final List<Map<String, dynamic>> partes = [
    {"nome": "Motor", "status": "Problema"},
    {"nome": "Asa Esquerda", "status": "OK"},
    {"nome": "Asa Direita", "status": "Manutenção"},
    {"nome": "Trem de Pouso", "status": "Problema"},
 
  ];

  Color getCor(String status) {
    switch (status) {
      case "Problema":
        return Colors.red;
      case "OK":
        return Colors.green;
      case "Manutenção":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mapa da Aeronave - ${aeronave["prefixo"]}"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // ✈️ "Mapa" simplificado
            Expanded(
              child: GridView.builder(
                itemCount: partes.length,
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  var parte = partes[index];

                  return GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text(parte["nome"]),
                          content: Text(
                              "Status: ${parte["status"]}"),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: getCor(parte["status"]),
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          parte["nome"],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // 📊 Legenda
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround,
              children: [
                legenda("Problema", Colors.red),
                legenda("OK", Colors.green),
                legenda("Manutenção", Colors.orange),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget legenda(String texto, Color cor) {
    return Row(
      children: [
        Container(width: 15, height: 15, color: cor),
        SizedBox(width: 5),
        Text(texto),
      ],
    );
  }
}