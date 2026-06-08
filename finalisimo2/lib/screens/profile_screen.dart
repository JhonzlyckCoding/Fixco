import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:finalisimo2/models/tecnico_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';

class ProfileScreen extends StatefulWidget {
  final Tecnico tecnico;
  const ProfileScreen({super.key, required this.tecnico});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late List<Resena> resenasLocales;

  @override
  void initState() {
    super.initState();
    resenasLocales = List.from(widget.tecnico.resenas);
    _cargarResenasGuardadas();
  }

  Future<void> _cargarResenasGuardadas() async {
    final prefs = await SharedPreferences.getInstance();
    final String? resenasJson = prefs.getString('resenas_${widget.tecnico.id}');
    if (resenasJson != null) {
      final List<dynamic> datosDecodificados = jsonDecode(resenasJson);
      setState(() {
        resenasLocales = datosDecodificados.map((item) => Resena.fromJson(item)).toList();
      });
    }
  }

  Future<void> _guardarResenasEnTelefono() async {
    final prefs = await SharedPreferences.getInstance();
    final String resenasJson = jsonEncode(resenasLocales.map((r) => r.toJson()).toList());
    await prefs.setString('resenas_${widget.tecnico.id}', resenasJson);
  }

  void _compartirPerfil() {
    Share.share(
      '¡Checa a ${widget.tecnico.nombre} en Quick-Fix Pénjamo!\n'
      'Oficio: ${widget.tecnico.oficio}\n'
      'Contacto: ${widget.tecnico.telefono}'
    );
  }

  Future<void> _hacerLlamada() async {
    final Uri url = Uri.parse('tel:${widget.tecnico.telefono}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _abrirWhatsApp() async {
    final String mensaje = 'Hola ${widget.tecnico.nombre}, vi tu perfil en Quick-Fix.';
    final Uri url = Uri.parse('https://wa.me/52${widget.tecnico.telefono}?text=${Uri.encodeComponent(mensaje)}');
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  Widget _dibujarEstrellas(double puntuacion) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) => Icon(
        index < puntuacion ? Icons.star : Icons.star_border,
        color: Colors.amber, size: 18,
      )),
    );
  }

  Future<void> _mostrarFormularioResena() async {
    final nomCon = TextEditingController();
    final comCon = TextEditingController();
    double cal = 5.0;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateD) => AlertDialog(
          title: const Text('Nueva Reseña'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nomCon, decoration: const InputDecoration(labelText: 'Nombre')),
              TextField(controller: comCon, decoration: const InputDecoration(labelText: 'Comentario')),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) => IconButton(
                  icon: Icon(i < cal ? Icons.star : Icons.star_border, color: Colors.amber),
                  onPressed: () => setStateD(() => cal = i + 1.0),
                )),
              )
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cerrar')),
            FilledButton(
              onPressed: () async {
                if (nomCon.text.isNotEmpty) {
                  setState(() => resenasLocales.insert(0, Resena(usuario: nomCon.text, comentario: comCon.text, puntuacion: cal)));
                  await _guardarResenasEnTelefono();
                  if (mounted) Navigator.pop(context);
                }
              },
              child: const Text('Publicar'),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [IconButton(icon: const Icon(Icons.share), onPressed: _compartirPerfil)],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(widget.tecnico.nombre, style: const TextStyle(color: Colors.white, shadows: [Shadow(color: Colors.black, blurRadius: 8)])),
              background: Hero(
                tag: 'avatar-${widget.tecnico.id}',
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(widget.tecnico.foto, fit: BoxFit.cover, alignment: Alignment.topCenter),
                    const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.black45, Colors.transparent, Colors.black87]))),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Chip(label: Text(widget.tecnico.oficio)),
                      _dibujarEstrellas(widget.tecnico.calificacion),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Contacto', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ListTile(
                    onTap: _hacerLlamada,
                    leading: const Icon(Icons.phone, color: Colors.blue),
                    title: const Text('Llamada normal'),
                    subtitle: Text(widget.tecnico.telefono),
                    tileColor: Colors.blue.withOpacity(0.05),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  const SizedBox(height: 20),
                  Text(widget.tecnico.descripcion, style: const TextStyle(fontSize: 16)),
                  const Divider(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Reseñas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      TextButton(onPressed: _mostrarFormularioResena, child: const Text('Escribir')),
                    ],
                  ),
                  ...resenasLocales.map((r) => Card(
                    child: ListTile(
                      title: Text(r.usuario),
                      subtitle: Text(r.comentario),
                      trailing: Text('⭐ ${r.puntuacion}'),
                    ),
                  )),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirWhatsApp,
        backgroundColor: Colors.green,
        icon: const Icon(Icons.chat, color: Colors.white),
        label: const Text('WhatsApp', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}