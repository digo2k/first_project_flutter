import 'package:flutter/material.dart';

class ListviewPage extends StatelessWidget {
  const ListviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List View')),
      /* body: ListView.builder(
        itemCount: 100,
        itemBuilder: (context, index) {
          print('Corregando o index: $index');
          return ListTile(
            leading: Icon(Icons.star),
            title: Text('Item $index'),
            subtitle: Text('Subtitle $index'),
            trailing: Icon(Icons.arrow_forward),
          );
        },
      ), */
      body: ListView.separated(
        itemCount: 100,
        separatorBuilder: (context, index) {
          return Divider(color: Colors.black, thickness: 2);
        },
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.amber,
              child: Text('$index'),
            ),
            title: Text('Item $index'),
            subtitle: Text('Subtitle $index'),
            trailing: Icon(Icons.arrow_forward),
          );
        },
      ),
    );
  }
}
