import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const PreventivoFacileApp());

class PreventivoFacileApp extends StatelessWidget {
  const PreventivoFacileApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Preventivo Facile',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme:
              ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
          useMaterial3: true,
        ),
        home: const HomePage(),
      );
}

class QuoteItem {
  QuoteItem(
      {required this.description, required this.quantity, required this.price});
  String description;
  double quantity;
  double price;
  double get total => quantity * price;
  Map<String, dynamic> toJson() =>
      {'description': description, 'quantity': quantity, 'price': price};
  factory QuoteItem.fromJson(Map<String, dynamic> json) => QuoteItem(
        description: json['description'] as String? ?? '',
        quantity: (json['quantity'] as num?)?.toDouble() ?? 1,
        price: (json['price'] as num?)?.toDouble() ?? 0,
      );
}

class Quote {
  Quote({
    required this.id,
    required this.client,
    required this.title,
    required this.items,
    required this.vatRate,
    required this.createdAt,
    this.accepted = false,
  });
  final String id;
  String client;
  String title;
  List<QuoteItem> items;
  double vatRate;
  final DateTime createdAt;
  bool accepted;
  double get subtotal => items.fold(0, (sum, item) => sum + item.total);
  double get vat => subtotal * vatRate / 100;
  double get total => subtotal + vat;
  Map<String, dynamic> toJson() => {
        'id': id,
        'client': client,
        'title': title,
        'items': items.map((e) => e.toJson()).toList(),
        'vatRate': vatRate,
        'createdAt': createdAt.toIso8601String(),
        'accepted': accepted,
      };
  factory Quote.fromJson(Map<String, dynamic> json) => Quote(
        id: json['id'] as String,
        client: json['client'] as String? ?? '',
        title: json['title'] as String? ?? '',
        items: [
          for (final item in (json['items'] as List? ?? []))
            QuoteItem.fromJson(Map<String, dynamic>.from(item as Map)),
        ],
        vatRate: (json['vatRate'] as num?)?.toDouble() ?? 22,
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
        accepted: json['accepted'] as bool? ?? false,
      );
}

String euro(double value) =>
    '${value.toStringAsFixed(2).replaceAll('.', ',')} €';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Quote> _quotes = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('quotes') ?? [];
    if (!mounted) return;
    setState(() {
      _quotes = [
        for (final entry in raw)
          Quote.fromJson(jsonDecode(entry) as Map<String, dynamic>),
      ];
      _loading = false;
    });
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        'quotes', _quotes.map((q) => jsonEncode(q.toJson())).toList());
  }

  Future<void> _editQuote([Quote? quote]) async {
    final result = await Navigator.of(context).push<Quote>(
      MaterialPageRoute(builder: (_) => QuoteEditorPage(quote: quote)),
    );
    if (result == null) return;
    setState(() {
      final index = _quotes.indexWhere((q) => q.id == result.id);
      if (index >= 0) {
        _quotes[index] = result;
      } else {
        _quotes.insert(0, result);
      }
    });
    await _save();
  }

  @override
  Widget build(BuildContext context) {
    final totalAccepted = _quotes
        .where((q) => q.accepted)
        .fold<double>(0, (sum, q) => sum + q.total);
    return Scaffold(
      appBar: AppBar(title: const Text('Preventivo Facile')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editQuote(),
        icon: const Icon(Icons.add),
        label: const Text('Nuovo preventivo'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _quotes.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Nessun preventivo.\nTocca “Nuovo preventivo” per crearne uno in pochi minuti.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.euro),
                        title: const Text('Totale preventivi accettati'),
                        trailing: Text(euro(totalAccepted),
                            style: Theme.of(context).textTheme.titleMedium),
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (final quote in _quotes)
                      Card(
                        child: ListTile(
                          leading: Icon(
                            quote.accepted
                                ? Icons.check_circle
                                : Icons.description_outlined,
                            color: quote.accepted ? Colors.green : null,
                          ),
                          title: Text(
                              quote.title.isEmpty ? 'Preventivo' : quote.title),
                          subtitle: Text(
                              '${quote.client}\n${euro(quote.total)} IVA inclusa'),
                          isThreeLine: true,
                          trailing: PopupMenuButton<String>(
                            onSelected: (value) async {
                              if (value == 'pdf') {
                                await shareQuotePdf(quote);
                              } else if (value == 'accepted') {
                                setState(
                                    () => quote.accepted = !quote.accepted);
                                await _save();
                              } else if (value == 'delete') {
                                setState(() => _quotes.remove(quote));
                                await _save();
                              }
                            },
                            itemBuilder: (_) => [
                              const PopupMenuItem(
                                  value: 'pdf', child: Text('Invia PDF')),
                              PopupMenuItem(
                                value: 'accepted',
                                child: Text(quote.accepted
                                    ? 'Segna da accettare'
                                    : 'Segna accettato'),
                              ),
                              const PopupMenuItem(
                                  value: 'delete', child: Text('Elimina')),
                            ],
                          ),
                          onTap: () => _editQuote(quote),
                        ),
                      ),
                  ],
                ),
    );
  }
}

class QuoteEditorPage extends StatefulWidget {
  const QuoteEditorPage({super.key, this.quote});
  final Quote? quote;
  @override
  State<QuoteEditorPage> createState() => _QuoteEditorPageState();
}

class _QuoteEditorPageState extends State<QuoteEditorPage> {
  late final TextEditingController _client;
  late final TextEditingController _title;
  late final List<QuoteItem> _items;
  late double _vatRate;

  @override
  void initState() {
    super.initState();
    _client = TextEditingController(text: widget.quote?.client ?? '');
    _title = TextEditingController(text: widget.quote?.title ?? '');
    _items = widget.quote?.items
            .map((e) => QuoteItem(
                description: e.description,
                quantity: e.quantity,
                price: e.price))
            .toList() ??
        [QuoteItem(description: '', quantity: 1, price: 0)];
    _vatRate = widget.quote?.vatRate ?? 22;
  }

  @override
  void dispose() {
    _client.dispose();
    _title.dispose();
    super.dispose();
  }

  Quote _buildQuote() => Quote(
        id: widget.quote?.id ??
            DateTime.now().microsecondsSinceEpoch.toString(),
        client: _client.text.trim(),
        title: _title.text.trim(),
        items: _items.where((e) => e.description.trim().isNotEmpty).toList(),
        vatRate: _vatRate,
        createdAt: widget.quote?.createdAt ?? DateTime.now(),
        accepted: widget.quote?.accepted ?? false,
      );

  @override
  Widget build(BuildContext context) {
    final quote = _buildQuote();
    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.quote == null ? 'Nuovo preventivo' : 'Modifica preventivo'),
        actions: [
          IconButton(
            tooltip: 'Invia PDF',
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () => shareQuotePdf(quote),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _client,
            decoration: const InputDecoration(
                labelText: 'Cliente', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _title,
            decoration: const InputDecoration(
                labelText: 'Lavoro (es. Rifacimento bagno)',
                border: OutlineInputBorder()),
          ),
          const SizedBox(height: 20),
          Text('Voci', style: Theme.of(context).textTheme.titleMedium),
          for (var i = 0; i < _items.length; i++) ...[
            const SizedBox(height: 12),
            TextFormField(
              initialValue: _items[i].description,
              decoration: InputDecoration(
                  labelText: 'Descrizione ${i + 1}',
                  border: const OutlineInputBorder()),
              onChanged: (value) =>
                  setState(() => _items[i].description = value),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: _items[i].quantity.toString(),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                        labelText: 'Quantità', border: OutlineInputBorder()),
                    onChanged: (value) => setState(() => _items[i].quantity =
                        double.tryParse(value.replaceAll(',', '.')) ?? 0),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    initialValue: _items[i].price.toString(),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                        labelText: 'Prezzo €', border: OutlineInputBorder()),
                    onChanged: (value) => setState(() => _items[i].price =
                        double.tryParse(value.replaceAll(',', '.')) ?? 0),
                  ),
                ),
                IconButton(
                  tooltip: 'Rimuovi voce',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: _items.length == 1
                      ? null
                      : () => setState(() => _items.removeAt(i)),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => setState(() => _items
                .add(QuoteItem(description: '', quantity: 1, price: 0))),
            icon: const Icon(Icons.add),
            label: const Text('Aggiungi voce'),
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<double>(
            initialValue: _vatRate,
            decoration: const InputDecoration(
                labelText: 'IVA', border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(value: 0, child: Text('0%')),
              DropdownMenuItem(value: 4, child: Text('4%')),
              DropdownMenuItem(value: 10, child: Text('10%')),
              DropdownMenuItem(value: 22, child: Text('22%')),
            ],
            onChanged: (value) => setState(() => _vatRate = value ?? 22),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _TotalRow('Imponibile', euro(quote.subtotal)),
                  _TotalRow('IVA ${_vatRate.toInt()}%', euro(quote.vat)),
                  const Divider(),
                  _TotalRow('Totale', euro(quote.total), bold: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              if (_client.text.trim().isEmpty || quote.items.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content:
                          Text('Inserisci cliente e almeno una voce.')),
                );
                return;
              }
              Navigator.of(context).pop(quote);
            },
            icon: const Icon(Icons.save),
            label: const Text('Salva preventivo'),
          ),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow(this.label, this.value, {this.bold = false});
  final String label;
  final String value;
  final bool bold;
  @override
  Widget build(BuildContext context) {
    final style = bold
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyLarge;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(label, style: style), Text(value, style: style)],
    );
  }
}

Future<void> shareQuotePdf(Quote quote) async {
  final doc = pw.Document();
  doc.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('Preventivo',
              style:
                  pw.TextStyle(fontSize: 26, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 8),
          if (quote.title.isNotEmpty) pw.Text(quote.title),
          pw.Text('Cliente: ${quote.client}'),
          pw.SizedBox(height: 20),
          pw.TableHelper.fromTextArray(
            headers: ['Descrizione', 'Quantità', 'Prezzo', 'Totale'],
            data: [
              for (final item in quote.items)
                [
                  item.description,
                  item.quantity.toString(),
                  euro(item.price),
                  euro(item.total),
                ],
            ],
          ),
          pw.SizedBox(height: 20),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                pw.Text('Imponibile: ${euro(quote.subtotal)}'),
                pw.Text('IVA ${quote.vatRate.toInt()}%: ${euro(quote.vat)}'),
                pw.Text('Totale: ${euro(quote.total)}',
                    style: pw.TextStyle(
                        fontSize: 16, fontWeight: pw.FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    ),
  );
  await Printing.sharePdf(
    bytes: await doc.save(),
    filename: 'preventivo-${quote.client}.pdf',
  );
}
