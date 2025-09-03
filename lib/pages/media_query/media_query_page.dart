import 'package:flutter/material.dart';

class MediaQueryPage extends StatelessWidget {
  const MediaQueryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Media Query Page')),
      body: Center(
        child: Container(
          color: Colors.blue,
          child: Column(
            children: [
              Text('Largura ${mediaQuery.size.width}'),
              Text('Altura ${mediaQuery.size.height}'),
              Text('Orientacao ${mediaQuery.orientation}'),
              Text('Tamanho Appbar $kToolbarHeight'),
            ],
          ),
        ),
      ),
    );
  }
}
