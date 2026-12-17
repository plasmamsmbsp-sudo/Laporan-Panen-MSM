import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/restan_blok_lhp.dart';
import '../utils/wa_restan_formatter.dart';

class RestanBlokPage extends StatefulWidget {
  const RestanBlokPage({super.key});

  @override
  State<RestanBlokPage> createState() => _RestanBlokPageState();
}

class _RestanBlokPageState extends State<RestanBlokPage> {
  static const Color kGreenDark = Color(0xFF1B4332);
  static const Color kGold = Color(0xFFD4AF37);

  final _formKey = GlobalKey<FormState>();
  String _afdeling = 'Plasma BSP';
  final _blokCtrl = TextEditingController();
  final _panenCtrl = TextEditingController();
  final _angkutCtrl = TextEditingController();
  final _berondolanCtrl = TextEditingController(text: '0');
  final _bjrCtrl = TextEditingController(text: '16.5');
  final _ketCtrl = TextEditingController();

  final List<RestanBlokLhp> _daftarRestan = [];

  @override
  void dispose() {
    _blokCtrl.dispose();
    _panenCtrl.dispose();
    _angkutCtrl.dispose();
    _berondolanCtrl.dispose();
    _bjrCtrl.dispose();
    _ketCtrl.dispose();
    super.dispose();
  }

  void _tambahData() {
    if (!_formKey.currentState!.validate()) return;
    final item = RestanBlokLhp(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      tanggal: DateTime.now(),
      afdeling: _afdeling,
      blok: _blokCtrl.text.trim().toUpperCase(),
      janjangPanen: int.tryParse(_panenCtrl.text.trim()) ?? 0,
      janjangAngkut: int.tryParse(_angkutCtrl.text.trim()) ?? 0,
      berondolanKg: double.tryParse(_berondolanCtrl.text.trim()) ?? 0.0,
      bjr: double.tryParse(_bjrCtrl.text.trim()) ?? 0.0,
      keterangan: _ketCtrl.text.trim(),
    );
    setState(() {
      _daftarRestan.add(item);
      _blokCtrl.clear();
      _panenCtrl.clear();
      _angkutCtrl.clear();
      _berondolanCtrl.text = '0';
      _ketCtrl.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data restan blok berhasil ditambahkan')),
    );
  }

  void _salinLaporanWa() {
    if (_daftarRestan.isEmpty) return;
    final now = DateTime.now();
    final tgl = '${now.day.toString().padLeft(2, '0')}-${now.month.toString().padLeft(2, '0')}-${now.year}';
    final teks = formatLaporanWaRestanLhp(
      tanggalLabel: tgl,
      afdeling: _afdeling,
      daftarRestan: _daftarRestan,
    );
    Clipboard.setData(ClipboardData(text: teks));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Laporan WhatsApp disalin ke clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restan Blok Panen LHP', style: TextStyle(color: Colors.white)),
        backgroundColor: kGreenDark,
        iconTheme: const IconThemeData(color: kGold),
        actions: [
          IconButton(
            onPressed: _salinLaporanWa,
            icon: const Icon(Icons.copy, color: kGold),
            tooltip: 'Salin Laporan WhatsApp',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Form(
              key: _formKey,
              child: Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DropdownButtonFormField<String>(
                        value: _afdeling,
                        decoration: const InputDecoration(labelText: 'Afdeling'),
                        items: const [
                          DropdownMenuItem(value: 'Plasma BSP', child: Text('Plasma BSP')),
                          DropdownMenuItem(value: 'Plasma MSM', child: Text('Plasma MSM')),
                        ],
                        onChanged: (v) => setState(() => _afdeling = v ?? 'Plasma BSP'),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _blokCtrl,
                        decoration: const InputDecoration(labelText: 'Blok (misal: A12)'),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _panenCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(labelText: 'Panen (Jjg)'),
                              validator: (v) => (v == null || v.trim().isEmpty) ? 'Wajib' : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _angkutCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(labelText: 'Angkut (Jjg)'),
                              validator: (v) => (v == null || v.trim().isEmpty) ? 'Wajib' : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _bjrCtrl,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'BJR (Kg)'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: _berondolanCtrl,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Berondolan (Kg)'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _ketCtrl,
                        decoration: const InputDecoration(labelText: 'Keterangan (Opsional)'),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kGreenDark,
                          foregroundColor: kGold,
                        ),
                        onPressed: _tambahData,
                        icon: const Icon(Icons.add),
                        label: const Text('Simpan Blok'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ..._daftarRestan.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              return Card(
                child: ListTile(
                  title: Text('Blok ${item.blok} — Restan: ${item.janjangRestan} jjg'),
                  subtitle: Text(
                    'Panen: ${item.janjangPanen} | Angkut: ${item.janjangAngkut} | '
                    'Est. ${item.tonaseRestanKg.toStringAsFixed(0)} kg | Berondolan: ${item.berondolanKg} kg',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => setState(() => _daftarRestan.removeAt(i)),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
