import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Sabores50Screen extends StatefulWidget {
  const Sabores50Screen({super.key});

  @override
  State<Sabores50Screen> createState() => _Sabores50ScreenState();
}

class _Sabores50ScreenState extends State<Sabores50Screen> {
  final int limite = 50;

  final List<Map<String, dynamic>> sabores = [
    {"nome": "Calabresa", "qtd": 0, "img": "assets/calabresa.jpg"},
    {"nome": "Presunto e queijo", "qtd": 0, "img": "assets/presunto.jpg"},
    {"nome": "Bolinha 2 queijos", "qtd": 0, "img": "assets/queijo.jpg"},
    {"nome": "Frango c/ requeijão", "qtd": 0, "img": "assets/frango.jpg"},
    {"nome": "Salsicha", "qtd": 0, "img": "assets/salsicha.jpg"},
    {"nome": "Bolinha de milho", "qtd": 0, "img": "assets/milho.jpg"},
    {"nome": "Kibe com queijo", "qtd": 0, "img": "assets/kibe.jpg"},
    {"nome": "Coxinha de frango", "qtd": 0, "img": "assets/coxinha.jpg"},
  ];

  late List<TextEditingController> controllers;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(
      sabores.length,
      (index) => TextEditingController(
        text: sabores[index]["qtd"].toString(),
      ),
    );
  }

  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  int get total =>
      sabores.fold(0, (sum, item) => sum + (item["qtd"] as int));

  void atualizarQuantidade(int index, String valorTexto) {
    final int valorAtual = sabores[index]["qtd"] as int;

    if (valorTexto.isEmpty) {
      setState(() {
        sabores[index]["qtd"] = 0;
      });
      return;
    }

    final int? novoValor = int.tryParse(valorTexto);

    if (novoValor == null || novoValor < 0) {
      controllers[index].text = valorAtual.toString();
      controllers[index].selection = TextSelection.fromPosition(
        TextPosition(offset: controllers[index].text.length),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite um número válido')),
      );
      return;
    }

    final int novoTotal = total - valorAtual + novoValor;

    if (novoTotal > limite) {
      controllers[index].text =
          valorAtual == 0 ? '' : valorAtual.toString();

      controllers[index].selection = TextSelection.fromPosition(
        TextPosition(offset: controllers[index].text.length),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Máximo de $limite salgadinhos no total'),
        ),
      );
      return;
    }

    setState(() {
      sabores[index]["qtd"] = novoValor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC222),
      body: Column(
        children: [
          const SizedBox(height: 60),

          const Text(
            'Escolha os sabores',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          Text('$total / $limite'),

          const SizedBox(height: 10),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: ListView.builder(
                itemCount: sabores.length,
                itemBuilder: (context, index) {
                  final item = sabores[index];
                  return _buildItem(item, index);
                },
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC222),
                ),
                onPressed: total == limite
                    ? () {
                        Navigator.pushNamed(context, '/resumo');
                      }
                    : null,
                child: const Text(
                  'Continuar',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildItem(Map item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              item["img"],
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              item["nome"],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(
            width: 70,
            child: TextField(
              controller: controllers[index],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              onTap: () {
                if (controllers[index].text == '0') {
                  controllers[index].clear();
                }
              },
              
              onChanged: (value) {
                atualizarQuantidade(index, value);
              },
            ),
          ),
        ],
      ),
    );
  }
}