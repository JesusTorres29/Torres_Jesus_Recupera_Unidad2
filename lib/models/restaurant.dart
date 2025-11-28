class Restaurant {
  final String id;
  final String nombre;
  final String tipoCocina;
  final String descripcion;
  final String direccion;
  final String horario;
  final double calificacion;
  final String imagen;
  final String? telefono;
  final String? precioMedio;
  final String? web;

  Restaurant({
    required this.id,
    required this.nombre,
    required this.tipoCocina,
    required this.descripcion,
    required this.direccion,
    required this.horario,
    required this.calificacion,
    required this.imagen,
    this.telefono,
    this.precioMedio,
    this.web,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json, {String? generatedId}) {
    return Restaurant(
      id: json['id'] as String? ?? generatedId ?? '',
      nombre: json['nombre'] as String,
      tipoCocina: (json['tipo_cocina'] ?? json['tipoCocina']) as String,
      descripcion: json['descripcion'] as String,
      direccion: json['direccion'] as String,
      horario: json['horario'] as String,
      calificacion: (json['calificacion'] as num).toDouble(),
      imagen: json['imagen'] as String,
      telefono: json['telefono'] as String?,
      precioMedio: json['precio_medio'] as String? ?? json['precioMedio'] as String?,
      web: json['web'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'tipo_cocina': tipoCocina,
      'descripcion': descripcion,
      'direccion': direccion,
      'horario': horario,
      'calificacion': calificacion,
      'imagen': imagen,
      if (telefono != null) 'telefono': telefono,
      if (precioMedio != null) 'precio_medio': precioMedio,
      if (web != null) 'web': web,
    };
  }
}

