import 'package:app_loja/pages/login.page.dart';
import 'package:app_loja/utils/shared_keys.dart';
import 'package:app_loja/utils/shared_prefs.dart';
import 'package:flutter/material.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();

  bool _hidePassword = true;

  bool _doLogin = false;

  bool _validaEmail(String email) {
    if (!email.contains("@")) {
      return false;
    }

    // "ejrgeek@gmail.com"
    // ["ejrgeek", "gmail.com"]
    List<String> dominios = ["gmail.com", "outlook.com", "bol.com"];
    List<String> pattern = email.split("@");
    String emailDominio = pattern[1];

    return dominios.contains(emailDominio);
  }

  bool _validarTelefone(String telefone) {
    // regra: deve possuir 11 digitos
    return telefone.length == 11;
  }

  bool _validarNome(String nome) {
    // regra: deve possuir no minimo 3 letras
    return nome.split(" ")[0].length >= 3;
  }

  bool _validarSenha(String senha) {
    // regra: deve possuir no minimo 8 caracteres
    return senha.trim().length >= 8;
  }

  bool _validarSenhasIguais(String senha, String confirmacao) {
    // regra: deve verificar se as senhas são correspondentes
    return senha == confirmacao;
  }

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  //
                  FlutterLogo(size: 100),
                  //
                  TextFormField(
                    controller: _name,
                    validator: (value) {
                      if (!_validarNome(value!)) {
                        return "Nome invalido";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Nome",
                      hintText: "Digite seu nome",
                    ),
                  ),
                  //
                  SizedBox(height: 16),
                  //
                  TextFormField(
                    controller: _email,
                    validator: (value) {
                      if (!_validaEmail(value!)) {
                        return "Email inválido";
                      }
                      return null;
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "E-mail",
                      hintText: "Digite seu e-mail",
                    ),
                  ),
                  //
                  SizedBox(height: 16),
                  //
                  TextFormField(
                    controller: _phone,
                    validator: (value) {
                      if (!_validarTelefone(value!)) {
                        return "Telefone Inválido";
                      }
                      return null;
                    },
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Telefone",
                      hintText: "Digite seu Telefone",
                    ),
                  ),
                  //
                  SizedBox(height: 16),
                  //
                  TextFormField(
                    controller: _password,
                    obscureText: _hidePassword,
                    validator: (value) {
                      if (!_validarSenha(value!)) {
                        return "Senha deve ter no mínimo 8 caracteres";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _hidePassword = !_hidePassword;
                          });
                        },
                        icon: Icon(
                          _hidePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),
                      border: OutlineInputBorder(),
                      labelText: "Senha",
                      hintText: "Digite sua senha",
                    ),
                  ),
                  //
                  SizedBox(height: 16),
                  //
                  TextFormField(
                    controller: _confirmPassword,
                    obscureText: _hidePassword,
                    validator: (value) {
                      String errors = "";
                      if (!_validarSenha(value!)) {
                        errors += "Senha deve ter no mínimo 8 caracteres. ";
                      }
                      if (!_validarSenhasIguais(_password.text, value)) {
                        errors += "\nAs senhas devem ser iguais";
                      }
                      if (errors.isNotEmpty) {
                        return errors;
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _hidePassword = !_hidePassword;
                          });
                        },
                        icon: Icon(
                          _hidePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),
                      border: OutlineInputBorder(),
                      labelText: "Confirmação de Senha",
                      hintText: "Confirme sua senha",
                    ),
                  ),
                  //
                  SizedBox(height: 16),
                  //
                  SizedBox(height: 16),
                  //
                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          _doLogin = true;
                        });

                        Future.delayed(Duration(seconds: 5));

                        SharedPrefs prefs = SharedPrefs();

                        await prefs.write(SharedKeys.nameKey, _name.text);
                        await prefs.write(SharedKeys.emailKey, _email.text);
                        await prefs.write(SharedKeys.phoneKey, _phone.text);
                        await prefs.write(SharedKeys.passwordKey, _password.text);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginPage(),
                          ),
                        );
                      }
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.orange),
                      fixedSize: WidgetStatePropertyAll(Size(.maxFinite, 52)),
                    ),
                    child: _doLogin
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "CRIAR CONTA",
                            style: TextStyle(color: Colors.white),
                          ),
                  ),
                  //
                  //
                  //
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
