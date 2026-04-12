import 'package:flutter/material.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC222),

      body: Column(
        children: [
          const SizedBox(height: 60),

          const Text(
            'Sobre o Aplicativo',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),

              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SizedBox(height: 10),

                    // 🍗 NOME DO APP
                    Text(
                      'Salgadinhos Jah',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 20),

                    // 🎯 OBJETIVO
                    Text(
                      'Objetivo do Aplicativo',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'O aplicativo tem como objetivo facilitar a realização de pedidos de salgados, permitindo que o usuário escolha sabores, quantidades e finalize o pedido e receba na sua casa de forma rápida e prática.',
                    ),

                    SizedBox(height: 20),

                    // 👥 INTEGRANTES
                    Text(
                      'Equipe de Desenvolvimento',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text('• Daniel Fredi'),
                    Text('• Breno Tales'),
                 

                    SizedBox(height: 20),

                    // 🎓 INFORMAÇÕES ACADÊMICAS
                    Text(
                      'Informações Acadêmicas',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text('Disciplina: Programação Mobile'),
                    Text('Instituição: FATEC'),
                    Text('Professor: Rodrigo Plotze'),

                    SizedBox(height: 20),

                    // 📱 VERSÃO
                    Text(
                      'Versão do Aplicativo',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text('Versão 1.0.0'),

                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}