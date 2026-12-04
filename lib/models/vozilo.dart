class Vozilo{
  final String id;
  final String naziv;
  final String registracija;
  final String kategorija;

  const Vozilo({
    required this.id,
    required this.naziv,
    required this.registracija,
    required this.kategorija,
  });

  Vozilo copyWith({
    String? id,
    String? naziv,
    String? registracija,
    String? kategorija,
  }) {
    return Vozilo(
      id: id ?? this.id,
      naziv: naziv ?? this.naziv,
      registracija: registracija ?? this.registracija,
      kategorija: kategorija ?? this.kategorija,
    );
  }

  Map<String, dynamic> toMap(){
    return {
      'id' : id,
      'naziv': naziv,
      'registracija': registracija,
      'kategorija': kategorija,
    };
  }

  factory Vozilo.fromMap(Map<dynamic,dynamic>map){
    return Vozilo(id: map['id'],
        naziv: map['naziv'],
        registracija: map['registracija'],
        kategorija: map['kategorija']
    );
  }
}