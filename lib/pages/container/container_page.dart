import 'package:flutter/material.dart';

class ContainerPage extends StatelessWidget {
  const ContainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exemplo de Container')),
      body: Center(
        child: Container(
          width: 200,
          height: 200,
          padding: EdgeInsets.all(40),
          color: Colors.red,
          child: Text('Container'),
        ),
      ),
    );
  }
}
