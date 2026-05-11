import 'package:flutter/material.dart';
import 'frota.dart';
import 'main.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController idController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[800],

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Icon(
                Icons.flight,
                size: 100,
                color: Colors.white,
              ),

              SizedBox(height: 20),

              Text(
                "AEROCHECK 2.0",
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 40),

              TextField(
                controller: idController,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  labelText: "ID",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              TextField(
                controller: senhaController,
                obscureText: true,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  labelText: "Senha",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {

                  String id = idController.text;
                  String senha = senhaController.text;

                  // LOGIN SIMPLES
                  if (id == "admin" && senha == "123") {

                    Navigator.pushReplacement(
                      context,

                      MaterialPageRoute(
                        builder: (context) => TelaFrota(),
                      ),
                    );

                  } else {

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("ID ou senha inválidos"),
                      ),
                    );
                  }
                },

                child: Text("Entrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}