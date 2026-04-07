import 'package:flutter/material.dart';

class CardapioScreen extends StatelessWidget {
  const CardapioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC222),

      body: Column(
        children: [
          const SizedBox(height: 60),

          // 🔥 Título
          const Text(
            'Cardápio',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Escolha a quantidade 🍗',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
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

              child: Column(
                children: [
                  const SizedBox(height: 20),

                  _buildOption(
                    context,
                    titulo: '50 Salgadinhos',
                    descricao: 'Perfeito para pequenas reuniões',
                    rota: '/sabores50',
                  ),

                  const SizedBox(height: 20),

             
                  _buildOption(
                    context,
                    titulo: '100 Salgadinhos',
                    descricao: 'Ideal para festas 🎉',
                    rota: '/sabores100',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildOption(BuildContext context,
      {required String titulo,
      required String descricao,
      required String rota}) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, rota);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
      
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  descricao,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),

            
            const Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    );
  }
}