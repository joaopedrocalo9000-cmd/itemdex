import 'package:flutter/material.dart';
import '../models/colecionavel.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _tituloController = TextEditingController();
  final _categoriaController = TextEditingController();
  String _estadoSelecionado = 'Novo';

  final List<String> _estados = ['Novo', 'Selado', 'Usado'];

  @override
  void dispose() {
    _tituloController.dispose();
    _categoriaController.dispose();
    super.dispose();
  }

  void _guardarItem() {
    final titulo = _tituloController.text.trim();
    final categoria = _categoriaController.text.trim();

    if (titulo.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escreve o nome do item antes de guardar.')),
      );
      return;
    }

    final novoItem = Colecionavel(
      titulo: titulo,
      categoria: categoria.isEmpty ? 'Geral' : categoria,
      estado: _estadoSelecionado,
    );

    Navigator.pop(context, novoItem);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Colecionável')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _tituloController,
              decoration: const InputDecoration(
                labelText: 'Nome do Item',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _categoriaController,
              decoration: const InputDecoration(
                labelText: 'Categoria (ex: Vinil, Jogo, Funko)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _estadoSelecionado,
              decoration: const InputDecoration(
                labelText: 'Estado de Conservação',
                border: OutlineInputBorder(),
              ),
              items: _estados
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (valor) {
                if (valor != null) {
                  setState(() => _estadoSelecionado = valor);
                }
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _guardarItem,
              icon: const Icon(Icons.save),
              label: const Text('Guardar na ItemDex'),
            ),
          ],
        ),
      ),
    );
  }
}