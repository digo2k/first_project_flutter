import 'package:device_preview/device_preview.dart';
import 'package:first_project/pages/botoes_rotacao_texto/botoes_rotacao_texto.dart';
import 'package:first_project/pages/cidades/cidades_page.dart';
import 'package:first_project/pages/container/container_page.dart';
import 'package:first_project/pages/dialogs/dialogs_page.dart';
import 'package:first_project/pages/forms/forms_page.dart';
import 'package:first_project/pages/home/home_page.dart';
import 'package:first_project/pages/layout_builder/layout_builder_page.dart';
import 'package:first_project/pages/rows_columns/rows_columns_page.dart';
import 'package:first_project/pages/media_query/media_query_page.dart';
import 'package:first_project/pages/scrolls/listview_page.dart';
import 'package:first_project/pages/scrolls/singlechildscrollview_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(DevicePreview(builder: (_) => MyApp(), enabled: false));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Examples',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      routes: {
        '/': (_) => HomePage(),
        '/container': (_) => ContainerPage(),
        '/rows_columns': (_) => RowsColumnsPage(),
        '/media_query': (_) => MediaQueryPage(),
        '/layout_builder': (_) => LayoutBuilderPage(),
        '/botoes_rotacao_texto': (_) => BotoesRotacaoTexto(),
        '/scrolls/single_child': (_) => SinglechildscrollviewPage(),
        '/scrolls/listview': (_) => ListviewPage(),
        '/dialogs': (_) => DialogsPage(),
        '/forms': (_) => FormsPage(),
        '/cidades': (_) => CidadesPage(),
      },
    );
  }
}
