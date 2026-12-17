class RestanBlokLhp {
  final String id;
  final DateTime tanggal;
  final String afdeling; // contoh: "Plasma BSP" atau "Plasma MSM"
  final String blok;
  final int janjangPanen;
  final int janjangAngkut;
  final double berondolanKg;
  final double bjr; // Berat Janjang Rata-rata (kg)
  final String keterangan;

  RestanBlokLhp({
    required this.id,
    required this.tanggal,
    required this.afdeling,
    required this.blok,
    required this.janjangPanen,
    required this.janjangAngkut,
    required this.berondolanKg,
    required this.bjr,
    this.keterangan = '',
  });

  // Perhitungan otomatis
  int get janjangRestan => janjangPanen - janjangAngkut;
  double get tonasePanenKg => janjangPanen * bjr;
  double get tonaseAngkutKg => janjangAngkut * bjr;
  double get tonaseRestanKg => janjangRestan * bjr;

  Map<String, dynamic> toMap() => {
        'id': id,
        'tanggal': tanggal.toIso8601String(),
        'afdeling': afdeling,
        'blok': blok,
        'janjang_panen': janjangPanen,
        'janjang_angkut': janjangAngkut,
        'berondolan_kg': berondolanKg,
        'bjr': bjr,
        'keterangan': keterangan,
      };

  factory RestanBlokLhp.fromMap(Map<String, dynamic> map) => RestanBlokLhp(
        id: map['id'],
        tanggal: DateTime.parse(map['tanggal']),
        afdeling: map['afdeling'],
        blok: map['blok'],
        janjangPanen: map['janjang_panen'],
        janjangAngkut: map['janjang_angkut'],
        berondolanKg: (map['berondolan_kg'] as num).toDouble(),
        bjr: (map['bjr'] as num).toDouble(),
        keterangan: map['keterangan'] ?? '',
      );
}
