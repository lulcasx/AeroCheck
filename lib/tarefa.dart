import 'package:flutter/material.dart';

class TelaTarefa extends StatefulWidget {
  @override
  _TarefasState createState() => _TarefasState();
}

class _TarefasState extends State<TelaTarefa> {
  List<Map<String, dynamic>> tarefas = [
    {
      "titulo": "Trocar óleo do motor",
      "status": "Pendente"
    },
    {
      "titulo": "Revisão elétrica",
      "status": "Concluído"
    },
    {
      "titulo": "Verificar trem de pouso",
      "status": "Em andamento"
    },
  ];

  Color getCor(String status) {
    switch (status) {
      case "Concluído":
        return Colors.green;
      case "Pendente":
        return Colors.red;
      case "Em andamento":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  void concluirTarefa(int index) {
    setState(() {
      tarefas[index]["status"] = "Concluído";
    });
  }

  Widget legenda(String texto, Color cor) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: cor,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 5),
        Text(texto),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Tarefas",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 10),

          // 🎨 Legenda logo abaixo do título
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              legenda("Pendente", Colors.red),
              legenda("Em andamento", Colors.orange),
              legenda("Concluído", Colors.green),
            ],
          ),

          SizedBox(height: 10),

          // 📋 Lista de tarefas
          Expanded(
            child: ListView.builder(
              itemCount: tarefas.length,
              itemBuilder: (context, index) {
                var tarefa = tarefas[index];

                return Card(
                  margin: EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(
                      tarefa["titulo"],
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle:
                        Text("Status: ${tarefa["status"]}"),
                    trailing: IconButton(
                      icon: Icon(Icons.check),
                      color: getCor(tarefa["status"]),
                      onPressed: () => concluirTarefa(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}