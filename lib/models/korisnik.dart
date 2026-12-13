class Korisnik {
  final String id;
  final String ime;
  final String prezime;
  final String vozackaHash;      // SHA-256 heš broja vozačke (radi zaštite podataka i duplikata)
  final String vozackaMaskirana; // npr. ••••••4A9
  final String pinHash;          // SHA-256 heš 4-cifrenog PIN-a za prijavu

  const Korisnik({
    required this.id,
    required this.ime,
    required this.prezime,
    required this.vozackaHash,
    required this.vozackaMaskirana,
    required this.pinHash,
  });

  String get punoIme => '$ime $prezime';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ime': ime,
      'prezime': prezime,
      'vozackaHash': vozackaHash,
      'vozackaMaskirana': vozackaMaskirana,
      'pinHash': pinHash,
    };
  }

  factory Korisnik.fromMap(Map<dynamic, dynamic> map) {
    return Korisnik(
      id: map['id'],
      ime: map['ime'],
      prezime: map['prezime'],
      vozackaHash: map['vozackaHash'],
      vozackaMaskirana: map['vozackaMaskirana'],
      pinHash: map['pinHash'],
    );
  }
}