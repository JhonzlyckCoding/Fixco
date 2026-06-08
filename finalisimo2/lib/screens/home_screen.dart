import 'package:flutter/material.dart';
import 'package:finalisimo2/models/tecnico_model.dart';
import 'package:finalisimo2/screens/profile_screen.dart';
import 'package:finalisimo2/main.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Tecnico> tecnicosFiltrados = [];
  String categoriaSeleccionada = 'Todos';
  
  final List<String> categorias = [
    'Todos', 'Mantenimiento', 'Plomero', 'Mecánico', 
    'Cerrajero', 'Jardinero', 'Electricista', 'Carpintero'
  ];
  
  TextEditingController controladorBusqueda = TextEditingController();

  @override
  void initState() {
    super.initState();
    tecnicosFiltrados = List.from(tecnicosDePrueba);
    tecnicosFiltrados.sort((a, b) => b.calificacion.compareTo(a.calificacion));
  }

  void _filtrarBusqueda(String texto) {
    setState(() {
      tecnicosFiltrados = tecnicosDePrueba.where((t) {
        final matchesQuery = t.nombre.toLowerCase().contains(texto.toLowerCase()) || 
                             t.oficio.toLowerCase().contains(texto.toLowerCase());
        final matchesCat = categoriaSeleccionada == 'Todos' || t.oficio == categoriaSeleccionada;
        return matchesQuery && matchesCat;
      }).toList();
      tecnicosFiltrados.sort((a, b) => b.calificacion.compareTo(a.calificacion));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick-Fix'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(themeNotifier.value == ThemeMode.light 
              ? Icons.dark_mode 
              : Icons.light_mode),
            onPressed: () {
              themeNotifier.value = themeNotifier.value == ThemeMode.light 
                ? ThemeMode.dark 
                : ThemeMode.light;
              setState(() {}); 
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: controladorBusqueda,
              onChanged: _filtrarBusqueda,
              decoration: InputDecoration(
                hintText: 'Buscar...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                filled: true,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: categorias.map((cat) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(cat),
                  selected: categoriaSeleccionada == cat,
                  onSelected: (val) {
                    setState(() { categoriaSeleccionada = cat; });
                    _filtrarBusqueda(controladorBusqueda.text);
                  },
                ),
              )).toList(),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: tecnicosFiltrados.length,
              itemBuilder: (context, index) {
                final t = tecnicosFiltrados[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: ListTile(
                    leading: Hero(
                      tag: 'avatar-${t.id}',
                      child: CircleAvatar(backgroundImage: AssetImage(t.foto)),
                    ),
                    title: Text(t.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${t.oficio} • ⭐ ${t.calificacion}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfileScreen(tecnico: t)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}