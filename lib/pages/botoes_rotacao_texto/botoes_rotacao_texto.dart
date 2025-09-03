import 'package:flutter/material.dart';

class BotoesRotacaoTexto extends StatelessWidget {
  const BotoesRotacaoTexto({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Botoes e Rotacao')),
      body: Center(
        child: Column(
          children: [
            RotatedBox(
              quarterTurns: -1,
              child: const Text('Texto Rotacionado'),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: EdgeInsets.all(20),
                minimumSize: Size(100, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                backgroundColor: Colors.amber[100],
                shadowColor: Colors.black,
                elevation: 5,
              ),
              child: Text('Salvar'),
            ),
            SizedBox(height: 20),
            IconButton(onPressed: () {}, icon: Icon(Icons.exit_to_app)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(20),
                minimumSize: Size(100, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                backgroundColor: Colors.amber[100],
                shadowColor: Colors.black,
                elevation: 5,
              ),
              child: Text('Elevated Button'),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.wallet_membership),
              label: Text('Elevated Button'),
            ),
            SizedBox(height: 20),
            InkWell(onTap: () {}, child: Text('InkWell')),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
