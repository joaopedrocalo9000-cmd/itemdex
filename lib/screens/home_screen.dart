import 'package:flutter/material.dart';
import '../models/colecionavel.dart';
import 'add_item_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Colecionavel> _itens = [];

  Future<void> _abrirFormulario() async {
    final novoItem = await Navigator.push<Colecionavel>(
      context,
      MaterialPageRoute(builder: (context) => const AddItemScreen()),
    );

    if (novoItem != null) {
      setState(() {
        _itens.add(novoItem);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ItemDex'),
        centerTitle: true,
      ),
      body: _itens.isEmpty
          ? const Center(
              child: Text('Ainda não tens itens. Clica no + para adicionar!'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _itens.length,
              itemBuilder: (context, index) {
                final item = _itens[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.inventory_2_outlined),
                    title: Text(item.titulo),
                    subtitle: Text('${item.categoria} • ${item.estado}'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormulario,
        child: const Icon(Icons.add),
      ),
    );
  }
}