import 'package:flutter/material.dart';
import 'package:tp1/widget/tache_tile.dart';
import 'package:tp1/Services/stockage_service.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final StockageService _stockage = StockageService();
  final TextEditingController _controller =
      TextEditingController();
  List<String> _taches = [];
  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final taches = await _stockage.chargerTaches();
    setState(() => _taches = taches);
  }

  void _ajouter() {
    final texte = _controller.text.trim();
    if (texte.isEmpty) return;
    setState(() => _taches.add(texte));
    _controller.clear();
    _stockage.souvegarderTaches(_taches);
  }

  void _supprimer(int index) {
    setState(() => _taches.removeAt(index));
    _stockage.souvegarderTaches(_taches);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mestaches')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Nouvelle tache',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (value) => _ajouter(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _ajouter,
                  child: const Text('Ajouter'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _taches.isEmpty
                ? const Center(
                    child: Text(
                      'Aucune tache pour le moment',
                    ),
                  )
                : ListView.builder(
                    itemCount: _taches.length,
                    itemBuilder: (context, i) => TacheTile(
                      text: _taches[i],
                      onSupprimer: () => _supprimer(i),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
