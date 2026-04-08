import 'package:app_loja/pages/create_account.dart';
import 'package:app_loja/pages/home.page.dart';
import 'package:app_loja/utils/shared_keys.dart';
import 'package:app_loja/utils/shared_prefs.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _login = TextEditingController();
  final TextEditingController _password = TextEditingController();

  bool _hidePassowrd = true;

  bool _doLogin = false;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  SizedBox(height: 16),
                  //
                  TextFormField(
                    controller: _login,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "O login é obrigatório";
                      }
                      if (!value.contains("@")) {
                        return "Insira um e-mail válido";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Login",
                      hintText: "Digite seu e-mail ou telefone",
                    ),
                  ),
                  //
                  SizedBox(height: 16),
                  //
                  TextFormField(
                    controller: _password,
                    obscureText: _hidePassowrd,
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return "A senha deve ter pelo menos 8 caracteres";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _hidePassowrd = !_hidePassowrd;
                          });
                        },
                        icon: Icon(
                          _hidePassowrd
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
                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        SharedPrefs prefs = SharedPrefs();

                        String storeEmail = await prefs.read(
                          SharedKeys.emailKey,
                        );
                        String storePassword = await prefs.read(
                          SharedKeys.passwordKey,
                        );

                        if (_login.text == storeEmail &&
                            _password.text == storePassword) {
                          setState(() {
                            _doLogin = true;
                          });

                          Future.delayed(Duration(seconds: 5));

                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => HomePage()),
                          );
                          setState(() {
                            _doLogin = false;
                          });
                        } else {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("As credenciais estão inválidas"),
                              content: TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("Entendi"),
                              ),
                            ),
                          );
                        }

                        /*
                        showDialog(
                          context: context, 
                          builder: (context) => AlertDialog(
                            title: Text("Realizando Login"),
                            content: SizedBox(
                              height: 100,
                              child: Center(
                                  child: CircularProgressIndicator(),
                              ),
                            ),
                          )
                        );*/

                        /* ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Realizando Login"))
                        ); */
                      }
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.blue),
                      fixedSize: WidgetStatePropertyAll(Size(.maxFinite, 52)),
                    ),
                    child: _doLogin
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text("ENTRAR", style: TextStyle(color: Colors.white)),
                  ),
                  //
                  SizedBox(height: 16),
                  //
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreateAccount(),
                        ),
                      );
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.orange),
                      fixedSize: WidgetStatePropertyAll(Size(.maxFinite, 52)),
                    ),
                    child: Text(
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
