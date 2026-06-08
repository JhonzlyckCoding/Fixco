class Resena {
  final String usuario;
  final String comentario;
  final double puntuacion;

  Resena({
    required this.usuario,
    required this.comentario,
    required this.puntuacion,
  });

  Map<String, dynamic> toJson() => {
    'usuario': usuario,
    'comentario': comentario,
    'puntuacion': puntuacion,
  };

  factory Resena.fromJson(Map<String, dynamic> json) => Resena(
    usuario: json['usuario'],
    comentario: json['comentario'],
    puntuacion: json['puntuacion'],
  );
}

class Tecnico {
  final String id;
  final String nombre;
  final String oficio;
  final double calificacion;
  final String telefono;
  final String descripcion;
  final List<Resena> resenas;
  final String foto;

  Tecnico({
    required this.id,
    required this.nombre,
    required this.oficio,
    required this.calificacion,
    required this.telefono,
    required this.descripcion,
    required this.resenas,
    required this.foto,
  });
}

final List<Tecnico> tecnicosDePrueba = [
  Tecnico(
    id: '1',
    nombre: 'Juan Carlos',
    oficio: 'Mantenimiento',
    calificacion: 4.8,
    telefono: '4691234567',
    descripcion: 'Servicio general de mantenimiento para el hogar. Pintura, albañilería ligera y reparaciones básicas en Pénjamo.',
    foto: 'assets/images/juan.png', // <-- Corregido a .png
    resenas: [
      Resena(usuario: 'Doña Mari', comentario: 'Muy cumplido, arregló mi puerta rápido.', puntuacion: 5.0),
      Resena(usuario: 'Jorge L.', comentario: 'Buen trabajo de pintura, lo recomiendo.', puntuacion: 4.5),
      Resena(usuario: 'Luis P.', comentario: 'Atento y cobra lo justo.', puntuacion: 5.0),
    ],
  ),
  Tecnico(
    id: '2',
    nombre: 'Maestro Toño',
    oficio: 'Plomero',
    calificacion: 4.7,
    telefono: '4694445566',
    descripcion: 'Especialista en fugas, tinacos y calentadores solares. 20 años de experiencia.',
    foto: 'assets/images/plomero.png',
    resenas: [
      Resena(usuario: 'Familia Ruiz', comentario: 'Instaló mi calentador solar sin problemas.', puntuacion: 5.0),
      Resena(usuario: 'Pedro', comentario: 'Sabe mucho, aunque llegó 10 min tarde.', puntuacion: 4.0),
      Resena(usuario: 'Ana M.', comentario: 'Me salvó de una inundación en la cocina.', puntuacion: 5.0),
    ],
  ),
  Tecnico(
    id: '3',
    nombre: 'Don Chuy',
    oficio: 'Mecánico',
    calificacion: 4.9,
    telefono: '4691112233',
    descripcion: 'Afinaciones, frenos y suspensión. Mecánica general a domicilio.',
    foto: 'assets/images/mecanico.png', 
    resenas: [
      Resena(usuario: 'Carlos S.', comentario: 'Honesto, no te inventa fallas.', puntuacion: 5.0),
      Resena(usuario: 'Beto', comentario: 'Dejó mi carro al cien para la verificación.', puntuacion: 5.0),
      Resena(usuario: 'Marcos', comentario: 'Excelente trato y herramienta profesional.', puntuacion: 4.8),
    ],
  ),
  Tecnico(
    id: '4',
    nombre: 'Cerrajero "El Rayo"',
    oficio: 'Cerrajero',
    calificacion: 4.6,
    telefono: '4697778899',
    descripcion: 'Apertura de casas y autos. Duplicados con chip y cambios de combinación.',
    foto: 'assets/images/cerrajero.png', 
    resenas: [
      Resena(usuario: 'Sofía', comentario: 'Olvidé las llaves adentro y llegó volando.', puntuacion: 5.0),
      Resena(usuario: 'Juan N.', comentario: 'Muy profesional y rápido.', puntuacion: 4.5),
      Resena(usuario: 'Cliente', comentario: 'Cobra un poco caro pero vale la pena por la urgencia.', puntuacion: 4.0),
    ],
  ),
  Tecnico(
    id: '5',
    nombre: 'Jardinería "El Edén"',
    oficio: 'Jardinero',
    calificacion: 4.8,
    telefono: '4690001122',
    descripcion: 'Poda estética, diseño de jardines y fumigación. Cuidado de plantas de ornato.',
    foto: 'assets/images/jardinero.png', 
    resenas: [
      Resena(usuario: 'Sra. Elena', comentario: 'Mis flores nunca se vieron mejor.', puntuacion: 5.0),
      Resena(usuario: 'Raúl', comentario: 'Muy detallista con el pasto.', puntuacion: 4.5),
      Resena(usuario: 'Vecino', comentario: 'Trae su propia podadora, muy eficiente.', puntuacion: 5.0),
    ],
  ),
  Tecnico(
    id: '6',
    nombre: 'Carlos Mendoza',
    oficio: 'Electricista',
    calificacion: 4.9,
    telefono: '4699876543',
    descripcion: 'Instalaciones eléctricas y reparación de cortos circuitos residenciales.',
    foto: 'assets/images/carlos.png', // <-- Corregido a .png
    resenas: [
      Resena(usuario: 'David', comentario: 'Encontró el corto rapidísimo.', puntuacion: 5.0),
      Resena(usuario: 'Laura', comentario: 'Muy limpio para trabajar, no dejó cables sueltos.', puntuacion: 4.8),
      Resena(usuario: 'Oscar', comentario: 'Excelente, lo volvería a contratar.', puntuacion: 5.0),
    ],
  ),
  Tecnico(
    id: '7',
    nombre: 'Roberto Gómez',
    oficio: 'Carpintero',
    calificacion: 4.5,
    telefono: '4694567890',
    descripcion: 'Muebles a medida y restauración de madera fina.',
    foto: 'assets/images/roberto.png', // <-- Corregido a .png
    resenas: [
      Resena(usuario: 'Luis F.', comentario: 'Me hizo un clóset a la medida que quedó espectacular.', puntuacion: 5.0),
      Resena(usuario: 'Carmen R.', comentario: 'Trabaja muy bien la madera.', puntuacion: 4.5),
      Resena(usuario: 'Héctor', comentario: 'Se tardó un poco más de lo acordado pero quedó bien.', puntuacion: 4.0),
    ],
  ),
];