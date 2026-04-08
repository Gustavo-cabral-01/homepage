import 'package:app_loja/models/product.model.dart';
import 'package:app_loja/pages/product_detail.page.dart';
import 'package:app_loja/utils/shared_keys.dart';
import 'package:app_loja/utils/shared_prefs.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Produto> listaProdutos = [
    Produto(
      nome: "Tênis Esportivo",
      preco: 299.90,
      descricao: "Ideal para corridas.",
      imagemUrl: "https://picsum.photos/200",
    ),
    Produto(
      nome: "Camiseta Algodão",
      preco: 79.00,
      descricao: "100% algodão orgânico.",
      imagemUrl: "https://picsum.photos/201",
    ),
    Produto(
      nome: "Relógio Digital",
      preco: 150.00,
      descricao: "Resistente à água.",
      imagemUrl: "https://picsum.photos/202",
    ),
  ];

  String nomeUsuario = "";

  void recuperarUsuario() async {
    SharedPrefs prefs = SharedPrefs();
    String storeName = await prefs.read(SharedKeys.nameKey);
    setState(() {
      nomeUsuario = storeName;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    recuperarUsuario();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //
      appBar: AppBar(
        title: Text("Bem-vinde, $nomeUsuario"),
        backgroundColor: Colors.amber,
        elevation: 6,
        shadowColor: Colors.black,
      ),
      //
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: listaProdutos.length,
                  itemBuilder: (context, index) {
                    final produto = listaProdutos[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: Image.network(produto.imagemUrl, width: 50),
                        title: Text(produto.nome),
                        subtitle: Text(
                          "R\$ ${produto.preco.toStringAsFixed(2)}",
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          // Navegação para a tela de detalhes
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProdutoDetalhesPage(produto: produto),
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
        ),
      ),
      //
    );
  }
}
