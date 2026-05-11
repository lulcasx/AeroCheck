import 'package:flutter/material.dart';

class TelaPerfil extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Perfil",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              print("Abrir configurações");
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30),

            // 👤 Foto de perfil + botão trocar
            Stack(
              alignment: Alignment.center,
              children: [
                //CircleAvatar(
                  //radius: 60,
                  //backgroundImage: AssetImage('fotos/mecanico.jpg',), // pode trocar depois
                //),
              CircleAvatar(
              radius: 60,

              backgroundImage: AssetImage(
                'fotos/download.png',
              ),
            ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: GestureDetector(
                    onTap: () {
                      print("Trocar foto");
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.edit, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // 🛠️ Cargo
            Text(
              "MECÂNICO DE MANUTENÇÃO DE AERONAVES",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            SizedBox(height: 10),

            // 🔧 Especialidade
            Text(
              "Especialidade: Motor",
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),

            SizedBox(height: 30),

            // 📜 Licenças e Certificações
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Licenças e Certificações",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 10),

                    // itens
                    Text("• Mecânica de Aeronaves"),
                    Text("• Manutenção de Motores"),
                    Text("• Suporte Técnico Aeronáutico"),
                    Text("• Segurança Operacional"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}