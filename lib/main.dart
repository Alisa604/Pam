import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator TVA',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TvaCalculatorPage(),
    );
  }
}

class TvaCalculatorPage extends StatefulWidget {
  const TvaCalculatorPage({super.key});

  @override
  State<TvaCalculatorPage> createState() => _TvaCalculatorPageState();
}

class _TvaCalculatorPageState extends State<TvaCalculatorPage> {
  // 1) PRELUAREA VALORILOR din TextField-uri prin controllere
  final TextEditingController _pretController = TextEditingController();
  final TextEditingController _tvaController =
  TextEditingController(text: '5'); // implicit 5% (poți scrie 5, 8 sau 20)

  String _mesajRezultat = '—';

  // 2) LOGICA: calcul TVA = pret_baza * (1 + procent/100)
  void _calculeaza() {
    // acceptă și virgula, și punctul
    String pretStr = _pretController.text.replaceAll(',', '.');
    String tvaStr = _tvaController.text.replaceAll(',', '.');

    final double? pret = double.tryParse(pretStr);
    final double? tva = double.tryParse(tvaStr);

    if (pret == null || tva == null) {
      setState(() => _mesajRezultat = 'Te rog introdu numere valide.');
      return;
    }
    final double total = pret * (1 + tva / 100);
    setState(() => _mesajRezultat = total.toStringAsFixed(2) + ' lei');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator TVA')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TextField 1: preț fără TVA (input numeric + zecimale)
            TextField(
              controller: _pretController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9\.,]')),
              ],
              decoration: const InputDecoration(
                labelText: 'Preț fără TVA',
                hintText: 'ex: 100 sau 199,99',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // TextField 2: procent TVA (introdu 5, 8 sau 20; dar poți pune orice %)
            TextField(
              controller: _tvaController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9\.,]')),
              ],
              decoration: const InputDecoration(
                labelText: 'Procent TVA (%)',
                hintText: 'ex: 5 sau 8 sau 20',
                suffixText: '%',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // ElevatedButton → leagă evenimentul onPressed de funcția de calcul
            ElevatedButton.icon(
              onPressed: _calculeaza,
              icon: const Icon(Icons.calculate),
              label: const Text('Calculează'),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
            ),
            const SizedBox(height: 24),

            // Text → afișează rezultatul (se actualizează după setState)
            Center(
              child: Text(
                'Preț final: $_mesajRezultat',
                style:
                const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),
            const Text(
              'Sugestie: scrie 5, 8 sau 20 la TVA (poți pune și alt procent).',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
