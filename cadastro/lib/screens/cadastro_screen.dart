import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'confirmacao_screen.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _nomeController = TextEditingController();
  final _idadeController = TextEditingController();
  final _emailController = TextEditingController();

  final _nomeFocusNode = FocusNode();
  final _idadeFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();

  String? _sexoSelecionado;
  bool _aceitouTermos = false;

  @override
  void dispose() {
    _nomeController.dispose();
    _idadeController.dispose();
    _emailController.dispose();
    _nomeFocusNode.dispose();
    _idadeFocusNode.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  void _mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensagem)));
  }

  void _cadastrar() {
    final nome = _nomeController.text.trim();
    final idadeTexto = _idadeController.text.trim();
    final email = _emailController.text.trim();

    if (nome.isEmpty) {
      _mostrarMensagem('Informe o nome.');
      return;
    }

    if (idadeTexto.isEmpty) {
      _mostrarMensagem('Informe a idade.');
      return;
    }

    late final int idade;
    try {
      idade = int.parse(idadeTexto);
    } catch (_) {
      _mostrarMensagem('A idade deve ser um número válido.');
      return;
    }

    if (idade < 18) {
      _mostrarMensagem('A idade deve ser maior ou igual a 18.');
      return;
    }

    if (email.isEmpty) {
      _mostrarMensagem('Informe o e-mail.');
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      _mostrarMensagem('Informe um e-mail válido.');
      return;
    }

    if (_sexoSelecionado == null) {
      _mostrarMensagem('Selecione o sexo.');
      return;
    }

    if (!_aceitouTermos) {
      _mostrarMensagem('Você precisa aceitar os termos de uso.');
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmacaoScreen(
          nome: nome,
          idade: idade,
          email: email,
          sexo: _sexoSelecionado!,
          aceitouTermos: _aceitouTermos,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(
        color: Color(0xFF36577E),
        fontWeight: FontWeight.w600,
      ),
      hintStyle: const TextStyle(
        color: Color(0xFF8BA0B8),
      ),
      prefixIcon: Icon(icon, color: const Color(0xFF36577E)),
      filled: true,
      fillColor: const Color(0xFFF8FBFF),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFD6E2F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFD6E2F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF2F80ED), width: 1.8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text('Cadastro de Usuário'),
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Stack(
                children: [
                  Positioned(
                    top: 14,
                    left: 18,
                    right: 18,
                    child: Container(
                      height: 18,
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCEBFF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: const Color(0xFFD7E4F2)),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x14000000),
                          blurRadius: 24,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          width: 82,
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F1FF),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Text(
                            'Cadastro',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF2F5D95),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Preencha os campos abaixo',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                            color: Color(0xFF173B67),
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Informe seus dados para concluir o cadastro.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6E86A1),
                          ),
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          controller: _nomeController,
                          focusNode: _nomeFocusNode,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) {
                            FocusScope.of(context).requestFocus(_idadeFocusNode);
                          },
                          decoration: _inputDecoration(
                            label: 'Nome',
                            hint: 'Digite seu nome completo',
                            icon: Icons.person_outline,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _idadeController,
                          focusNode: _idadeFocusNode,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) {
                            FocusScope.of(context).requestFocus(_emailFocusNode);
                          },
                          decoration: _inputDecoration(
                            label: 'Idade',
                            hint: 'Digite sua idade',
                            icon: Icons.cake_outlined,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _emailController,
                          focusNode: _emailFocusNode,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _cadastrar(),
                          decoration: _inputDecoration(
                            label: 'Email',
                            hint: 'Digite seu melhor e-mail',
                            icon: Icons.email_outlined,
                          ),
                        ),
                        const SizedBox(height: 16),
                        InputDecorator(
                          decoration: _inputDecoration(
                            label: 'Sexo',
                            hint: 'Selecione uma opção',
                            icon: Icons.wc_outlined,
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _sexoSelecionado,
                              isExpanded: true,
                              hint: const Text('Selecione o sexo'),
                              items: const [
                                DropdownMenuItem(
                                  value: 'Masculino',
                                  child: Text('Masculino'),
                                ),
                                DropdownMenuItem(
                                  value: 'Feminino',
                                  child: Text('Feminino'),
                                ),
                                DropdownMenuItem(
                                  value: 'Outro',
                                  child: Text('Outro'),
                                ),
                              ],
                              onChanged: (valor) {
                                setState(() {
                                  _sexoSelecionado = valor;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FBFF),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFD6E2F0)),
                          ),
                          child: CheckboxListTile(
                            value: _aceitouTermos,
                            contentPadding: EdgeInsets.zero,
                            activeColor: const Color(0xFF2F80ED),
                            controlAffinity: ListTileControlAffinity.leading,
                            title: const Text(
                              'Aceito os termos de uso',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF27496D),
                              ),
                            ),
                            onChanged: (valor) {
                              setState(() {
                                _aceitouTermos = valor ?? false;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _cadastrar,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2F80ED),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          child: const Text('Cadastrar'),
                        ),
                      ],
                    ),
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
