import 'package:flutter/material.dart';

class ResumoPedidoScreen extends StatefulWidget {
  const ResumoPedidoScreen({super.key});

  @override
  State<ResumoPedidoScreen> createState() => _ResumoPedidoScreenState();
}

class _ResumoPedidoScreenState extends State<ResumoPedidoScreen> {
  String formaPagamento = 'Pix';

  final TextEditingController enderecoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC222),

      body: Column(
        children: [
          const SizedBox(height: 60),

          const Text(
            'Concluir pedido',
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
                  children: [
                
                    const Text(
                      'Endereço de entrega',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: enderecoController,
                      decoration: InputDecoration(
                        hintText: 'Digite seu endereço',
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Forma de pagamento',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    RadioListTile(
                      title: const Text('Pix'),
                      value: 'Pix',
                      groupValue: formaPagamento,
                      onChanged: (value) {
                        setState(() {
                          formaPagamento = value!;
                        });
                      },
                    ),

                    RadioListTile(
                      title: const Text('Cartão'),
                      value: 'Cartão',
                      groupValue: formaPagamento,
                      onChanged: (value) {
                        setState(() {
                          formaPagamento = value!;
                        });
                      },
                    ),

                    RadioListTile(
                      title: const Text('Dinheiro'),
                      value: 'Dinheiro',
                      groupValue: formaPagamento,
                      onChanged: (value) {
                        setState(() {
                          formaPagamento = value!;
                        });
                      },
                    ),
                  ],
                ),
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
                onPressed: () {
                  if (enderecoController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Digite o endereço'),
                      ),
                    );
                    return;
                  }


                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Pedido realizado!'),
                      content: const Text(
                          'Seu pedido foi realizado com sucesso 🎉'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushNamedAndRemoveUntil(
                                context, '/home', (route) => false);
                          },
                          child: const Text('OK'),
                        )
                      ],
                    ),
                  );
                },
                child: const Text(
                  'Finalizar Pedido',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}