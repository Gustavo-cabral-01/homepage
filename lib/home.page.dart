import 'package:app_loja/user.model.dart';
import 'package:flutter/material.dart';

class Produto {
  final String nome;
  final double preco;
  final String descricao;
  final IconData icone;

  Produto({
    required this.nome, 
    required this.preco, 
    required this.descricao,
    required this.icone,
  });
}

class HomePage extends StatefulWidget {
  final Usuario usuario;
  const HomePage({super.key, required this.usuario});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  final List<Produto> listaProdutos = [
    Produto(
      nome: "Notebook Acer Nitro V15 Gamer", 
      preco: 4700.00, 
      descricao: "Intel i7, 16GB RAM, RTX 3060",
      icone: Icons.laptop,
    ),
    Produto(
      nome: "Smartphone Samsung Galaxy S26", 
      preco: 3830.50, 
      descricao: "Tela 6.7', 256GB, Câmera Tripla",
      icone: Icons.smartphone,
    ),
    Produto(
      nome: "Fone Bluetooth QCY", 
      preco: 250.90, 
      descricao: "Cancelamento de ruído e 20h de bateria",
      icone: Icons.headphones,
    ),
    Produto(
      nome: "Monitor LG UltraGear 180Hz 24 Polegadas", 
      preco: 1800.00, 
      descricao: "27 polegadas, IPS, 144Hz",
      icone: Icons.monitor,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bem-vindo, ${widget.usuario.nome}"),
        backgroundColor: Colors.amber,
        elevation: 4,
      ),
      body: Column(
        children: [
          
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.amber.withOpacity(0.1),
            width: double.maxFinite,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("E-mail: ${widget.usuario.email}", style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("Telefone: ${widget.usuario.telefone}"),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text("Nossos Produtos", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          
          Expanded(
            child: ListView.builder(
              itemCount: listaProdutos.length,
              itemBuilder: (context, index) {
                final prod = listaProdutos[index];
                return ListTile(
                  leading: Icon(prod.icone, color: Colors.blue),
                  title: Text(prod.nome),
                  subtitle: Text("R\$ ${prod.preco.toStringAsFixed(2)}"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetalhesProdutoPage(produto: prod),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


class DetalhesProdutoPage extends StatelessWidget {
  final Produto produto;
  const DetalhesProdutoPage({super.key, required this.produto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(produto.nome),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(produto.icone, size: 100, color: Colors.blue),
              const SizedBox(height: 24),
              Text(
                produto.nome,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                "R\$ ${produto.preco.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 24),
              Text(
                produto.descricao,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Voltar para a Loja"),
              )
            ],
          ),
        ),
      ),
    );
  }
}