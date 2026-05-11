import 'package:flutter/material.dart';

import 'mapa.dart';
import 'perfil.dart';
import 'tarefa.dart';

class TelaFrota extends StatefulWidget {
  @override
  _TelaFrotaState createState() => _TelaFrotaState();
}

class _TelaFrotaState extends State<TelaFrota> {

  final List<Map<String, dynamic>> aeronaves = [
    {
      "prefixo": "PR-ABC",
      "status": "Disponível",
      "jobs": <String>[
        "Troca de óleo",
        "Inspeção geral"
      ]
    },

    {
      "prefixo": "PT-XYZ",
      "status": "Off",
      "jobs": <String>[
        "Manutenção elétrica"
      ]
    },

    {
      "prefixo": "PS-AEB",
      "status": "Disponível",
      "jobs": <String>[
        "Limpeza",
        "Revisão de motor"
      ]
    },
  ];

  String busca = "";

  @override
  Widget build(BuildContext context) {

    var listaFiltrada = aeronaves.where((a) {

      String textoBusca = busca.toLowerCase();

      bool matchPrefixo =
          a["prefixo"].toLowerCase().contains(textoBusca);

      bool matchJobs = (a["jobs"] as List<String>).any(
        (job) => job.toLowerCase().contains(textoBusca),
      );

      return matchPrefixo || matchJobs;

    }).toList();

    int total = aeronaves.length;

    int disponiveis =
        aeronaves.where(
          (a) => a["status"] == "Disponível"
        ).length;

    int off =
        aeronaves.where(
          (a) => a["status"] == "Off"
        ).length;

    return Scaffold(

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.orange[800],

        title: Text(
          "Frota",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [

          // Barra de busca
          Padding(
            padding: EdgeInsets.all(16),

            child: TextField(

              decoration: InputDecoration(
                hintText: "Buscar prefixo ou job...",

                prefixIcon: Icon(Icons.search),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              onChanged: (value) {
                setState(() {
                  busca = value;
                });
              },
            ),
          ),

          // Painel
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),

            child: Container(

              padding: EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceAround,

                children: [

                  infoBox(
                    "TOTAL",
                    total,
                    Colors.orange,
                  ),

                  infoBox(
                    "DISPONÍVEIS",
                    disponiveis,
                    Colors.green,
                  ),

                  infoBox(
                    "OFF",
                    off,
                    Colors.red,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 10),

          // Lista
          Expanded(
            child: ListView.builder(

              itemCount: listaFiltrada.length,

              itemBuilder: (context, index) {

                var aeronave =
                    listaFiltrada[index];

                bool disponivel =
                    aeronave["status"] == "Disponível";

                return Card(

                  margin: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  elevation: 3,

                  child: ListTile(

                    contentPadding:
                        EdgeInsets.all(16),

                    leading: Icon(
                      Icons.airplanemode_active,
                      color: Colors.orange[800],
                      size: 40,
                    ),

                    title: Text(
                      "Aeronave: ${aeronave["prefixo"]}",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    subtitle: Text(
                      "Jobs: ${(aeronave["jobs"] as List<String>).join(", ")}",
                    ),

                    trailing: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        Text(
                          aeronave["status"],

                          style: TextStyle(
                            color: disponivel
                                ? Colors.green
                                : Colors.red,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.grey,
                        ),
                      ],
                    ),

                    onTap: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) =>
                              TelaMapa(
                                aeronave: aeronave,
                              ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // MENU INFERIOR
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: 0,

        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {

          // Frota
          if(index == 0){

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) =>
                    TelaFrota(),
              ),
            );
          }

          // Mapa
          if(index == 1){

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) =>
                    TelaMapa(
                      aeronave: aeronaves[0],
                    ),
              ),
            );
          }

          // Tarefas
          if(index == 2){

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) =>
                    TelaTarefa(),
              ),
            );
          }

          // Perfil
          if(index == 3){

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) =>
                    TelaPerfil(),
              ),
            );
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.flight),
            label: "Frota",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: "Mapa",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.task),
            label: "Tarefas",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Perfil",
          ),
        ],
      ),
    );
  }

  Widget infoBox(
    String titulo,
    int valor,
    Color cor,
  ) {

    return Column(
      children: [

        Text(
          titulo,
          style: TextStyle(fontSize: 12),
        ),

        SizedBox(height: 5),

        Text(
          valor.toString(),

          style: TextStyle(
            color: cor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}