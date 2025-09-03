import 'dart:convert';

import 'package:first_project/pages/cidades/model/cidade.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CidadesPage extends StatefulWidget {
  const CidadesPage({super.key});

  @override
  State<CidadesPage> createState() => _CidadesPageState();
}

class _CidadesPageState extends State<CidadesPage> {
  var cidades = <Cidade>[];

  @override
  void initState() {
    super.initState();
    _loadCities();
  }

  Future<void> _loadCities() async {
    final cidadesJson = await rootBundle.loadString('assets/cidades.json');
    setState(() {
      var cidadeList = json.decode(cidadesJson);
      cidades = cidadeList.map<Cidade>((city) => Cidade.fromMap(city)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Center(
        child: ListView.builder(
          itemCount: cidades.length,
          itemBuilder: (context, index) {
            var cidade = cidades[index];
            return ListTile(
              title: Text(cidade.cidade),
              subtitle: Text(cidade.estado),
            );
          },
        ),
      ),
    );
  }
}
