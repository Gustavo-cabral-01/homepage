import 'package:app_loja/home.page.dart'; 
import 'package:app_loja/user.model.dart';
import 'package:flutter/material.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();

  bool _hidePassword = true;

  String? _validarNome(String? value) {
    if (value == null || value.trim().isEmpty || value.trim().length < 3) {
      return "O nome deve ter no mínimo 3 caracteres";
    }
    return null;
  }

  String? _validarEmail(String? value) {
    if (value == null || !value.contains("@")) {
      return "E-mail inválido";
    }
    List<String> dominios = ["gmail.com", "outlook.com", "bol.com"];
    String dominio = value.split("@").last;
    if (!dominios.contains(dominio)) {
      return "Domínio não permitido (Use Gmail, Outlook ou Bol)";
    }
    return null;
  }

  String? _validarTelefone(String? value) {
    if (value == null || value.length != 11) {
      return "Deve possuir 11 dígitos";
    }
    return null;
  }

  String? _validarSenha(String? value) {
    if (value == null || value.trim().length < 6) {
      return "A senha deve ter no mínimo 6 caracteres";
    }
    return null;
  }

  String? _validarConfirmacao(String? value) {
    if (value != _password.text) {
      return "As senhas não são iguais";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Criar Conta")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const FlutterLogo(size: 80),
                  const SizedBox(height: 24),
                  
                  
                  TextFormField(
                    controller: _name,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Nome",
                    ),
                    validator: _validarNome,
                  ),
                  const SizedBox(height: 16),

                  
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "E-mail",
                    ),
                    validator: _validarEmail,
                  ),
                  const SizedBox(height: 16),

                  
                  TextFormField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Telefone (DDD + número)",
                    ),
                    validator: _validarTelefone,
                  ),
                  const SizedBox(height: 16),

                  
                  TextFormField(
                    controller: _password,
                    obscureText: _hidePassword,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: "Senha",
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _hidePassword = !_hidePassword),
                        icon: Icon(_hidePassword ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    validator: _validarSenha,
                  ),
                  const SizedBox(height: 16),

                  // Confirmação
                  TextFormField(
                    controller: _confirmPassword,
                    obscureText: _hidePassword,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Confirmação de Senha",
                    ),
                    validator: _validarConfirmacao,
                  ),
                  const SizedBox(height: 32),

                  ElevatedButton(
                    onPressed: () {
                      
                      if (_formKey.currentState!.validate()) {
                        
                        Usuario novoUsuario = Usuario(
                          nome: _name.text,
                          email: _email.text,
                          telefone: _phone.text,
                          senha: _password.text,
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomePage(usuario: novoUsuario),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: const Size(double.maxFinite, 52),
                    ),
                    child: const Text("CRIAR CONTA", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}