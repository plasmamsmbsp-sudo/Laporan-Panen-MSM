import '../models/restan_blok_lhp.dart';

String formatLaporanWaRestanLhp({
  required String tanggalLabel,
  required String afdeling,
  required List<RestanBlokLhp> daftarRestan,
}) {
  final buffer = StringBuffer();
  int totalPanen = 0;
  int totalAngkut = 0;
  int totalRestan = 0;
  double totalTonaseRestan = 0;
  double totalBerondolan = 0;

  buffer.writeln('LAPORAN RESTAN BLOK PANEN');
  buffer.writeln('Tanggal : $tanggalLabel');
  buffer.writeln('Afdeling : $afdeling');
  buffer.writeln('PT Kencana Agri');
  buffer.writeln('');

  for (final item in daftarRestan) {
    totalPanen += item.janjangPanen;
    totalAngkut += item.janjangAngkut;
    totalRestan += item.janjangRestan;
    totalTonaseRestan += item.tonaseRestanKg;
    totalBerondolan += item.berondolanKg;

    buffer.writeln('Blok : ${item.blok}');
    buffer.writeln('Panen : ${item.janjangPanen} janjang');
    buffer.writeln('Angkut : ${item.janjangAngkut} janjang');
    buffer.writeln('Restan : ${item.janjangRestan} janjang');
    buffer.writeln('Estimasi Berat Restan : ${item.tonaseRestanKg.toStringAsFixed(0)} kilogram');
    buffer.writeln('Berondolan : ${item.berondolanKg.toStringAsFixed(1)} kilogram');
    if (item.keterangan.isNotEmpty) {
      buffer.writeln('Keterangan : ${item.keterangan}');
    }
    buffer.writeln('');
  }

  buffer.writeln('TOTAL KESELURUHAN');
  buffer.writeln('Total Panen : $totalPanen janjang');
  buffer.writeln('Total Angkut : $totalAngkut janjang');
  buffer.writeln('Total Restan : $totalRestan janjang');
  buffer.writeln('Total Estimasi Berat Restan : ${totalTonaseRestan.toStringAsFixed(0)} kilogram');
  buffer.writeln('Total Berondolan : ${totalBerondolan.toStringAsFixed(1)} kilogram');

  return buffer.toString();
}
