import 'package:flutter/material.dart';
import 'data/duhinge_data.dart';

void main() {
  runApp(const DuhingeApp());
}

class DuhingeLot {
  final String code;
  final String crop;
  final String quantity;
  final String location;

  const DuhingeLot({
    required this.code,
    required this.crop,
    required this.quantity,
    required this.location,
  });
}

class DuhingeApp extends StatefulWidget {
  const DuhingeApp({super.key});

  @override
  State<DuhingeApp> createState() => _DuhingeAppState();
}

class _DuhingeAppState extends State<DuhingeApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<DuhingeLot> _lots = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Duhinge Export',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4E342E),
          primary: const Color(0xFF4E342E),
          secondary: const Color(0xFF2E7D32),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F4F0),
      ),
      home: !_entered
          ? DuhingeWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : DuhingeMainShell(
              isKirundi: _isKirundi,
              lots: _lots,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddLot: (crop, quantity, location) {
                setState(() {
                  final nextId = _lots.length + 1;
                  _lots.insert(
                    0,
                    DuhingeLot(
                      code: 'LOT-00$nextId',
                      crop: crop,
                      quantity: quantity,
                      location: location,
                    ),
                  );
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class DuhingeWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const DuhingeWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3E2723), Color(0xFF2E7D32)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'DUHINGE EXPORT',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Kurwiza umwimbu, kunagura akanovera, kudandaza hanze, gutanga akazi. »'
                        : '« Produire davantage, améliorer la qualité, exporter plus, créer des emplois. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Ikawa, icayi n’ipamba: impanuro z’ubuhinga, ingemwe zizewe, gukurikirana umwimbu n’amasoko.'
                        : 'Café, thé et coton : conseils techniques, pépinières vérifiées, suivi des lots et marchés.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4E342E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.local_shipping),
                label: Text(
                  rn ? 'TANGURA DUHINGE EXPORT' : 'COMMENCER',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DuhingeMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<DuhingeLot> lots;
  final ValueChanged<bool> onLanguageChanged;
  final void Function(String crop, String quantity, String location) onAddLot;
  final VoidCallback onBackHome;

  const DuhingeMainShell({
    super.key,
    required this.isKirundi,
    required this.lots,
    required this.onLanguageChanged,
    required this.onAddLot,
    required this.onBackHome,
  });

  @override
  State<DuhingeMainShell> createState() => _DuhingeMainShellState();
}

class _DuhingeMainShellState extends State<DuhingeMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      DuhingeGuidesScreen(isKirundi: rn),
      DuhingeLotsScreen(
        isKirundi: rn,
        lots: widget.lots,
        onAddLot: widget.onAddLot,
      ),
      DuhingeSuppliersScreen(isKirundi: rn),
      DuhingeMarketScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF4E342E),
        foregroundColor: Colors.white,
        title: const Text('Duhinge Export', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF4E342E), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Ibiterwa' : 'Filières',
          ),
          NavigationDestination(
            icon: const Icon(Icons.qr_code_outlined),
            selectedIcon: const Icon(Icons.qr_code),
            label: rn ? 'Umwimbu' : 'Mes lots',
          ),
          NavigationDestination(
            icon: const Icon(Icons.storefront_outlined),
            selectedIcon: const Icon(Icons.storefront),
            label: rn ? 'Ingemwe' : 'Intrants',
          ),
          NavigationDestination(
            icon: const Icon(Icons.trending_up_outlined),
            selectedIcon: const Icon(Icons.trending_up),
            label: rn ? 'Amasoko' : 'Marchés',
          ),
        ],
      ),
    );
  }
}

class DuhingeGuidesScreen extends StatelessWidget {
  final bool isKirundi;
  const DuhingeGuidesScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: duhingeCropGuides.length,
      itemBuilder: (context, i) {
        final g = duhingeCropGuides[i];
        final tips = rn ? g.tipsRn : g.tipsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(g.icon, style: const TextStyle(fontSize: 28)),
            title: Text(rn ? g.nameRn : g.nameFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
            subtitle: Text(rn ? g.focusRn : g.focusFr, style: const TextStyle(fontSize: 12)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: tips
                      .map((t) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $t', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class DuhingeLotsScreen extends StatefulWidget {
  final bool isKirundi;
  final List<DuhingeLot> lots;
  final void Function(String crop, String quantity, String location) onAddLot;

  const DuhingeLotsScreen({
    super.key,
    required this.isKirundi,
    required this.lots,
    required this.onAddLot,
  });

  @override
  State<DuhingeLotsScreen> createState() => _DuhingeLotsScreenState();
}

class _DuhingeLotsScreenState extends State<DuhingeLotsScreen> {
  int _cropIdx = 0;
  final _qtyCtrl = TextEditingController();
  final _locCtrl = TextEditingController();

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _locCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final crop = duhingeCropGuides[_cropIdx];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'ANDIKA UMWIMBU (GUKURIKIRANA)' : 'ENREGISTRER UN LOT (TRAÇABILITÉ)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF3E2723)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<int>(
          value: _cropIdx,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: List.generate(
            duhingeCropGuides.length,
            (i) => DropdownMenuItem(
              value: i,
              child: Text('${duhingeCropGuides[i].icon} ${rn ? duhingeCropGuides[i].nameRn : duhingeCropGuides[i].nameFr}'),
            ),
          ),
          onChanged: (v) {
            if (v != null) setState(() => _cropIdx = v);
          },
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _qtyCtrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: rn ? 'Ibiro vyasaruwe (kg)' : 'Quantité récoltée (kg)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _locCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Komine / Aho vyavuye' : 'Commune / Zone de production',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.add_box_outlined),
          label: Text(rn ? 'BIKA UMWIMBU' : 'ENREGISTRER LE LOT'),
          onPressed: () {
            final q = _qtyCtrl.text.trim();
            final l = _locCtrl.text.trim();
            if (q.isEmpty) return;
            widget.onAddLot(
              rn ? crop.nameRn : crop.nameFr,
              '$q kg',
              l.isEmpty ? (rn ? 'Ntitwamenyekanye' : 'Non précisée') : l,
            );
            _qtyCtrl.clear();
            _locCtrl.clear();
          },
        ),
        const SizedBox(height: 16),
        if (widget.lots.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn ? 'Nta mwimbu urabikwa.' : 'Aucun lot enregistré pour le moment.',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          )
        else
          ...widget.lots.map((lot) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.qr_code_2, color: Color(0xFF4E342E), size: 32),
                  title: Text('${lot.code} · ${lot.crop}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text('${lot.quantity} · 📍 ${lot.location}'),
                ),
              )),
      ],
    );
  }
}

class DuhingeSuppliersScreen extends StatelessWidget {
  final bool isKirundi;
  const DuhingeSuppliersScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'ABATANGA INGEMWE N’IBIKORESHO (DEMO)' : 'PÉPINIÈRES & FOURNISSEURS VÉRIFIÉS (DÉMO)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF3E2723)),
        ),
        const SizedBox(height: 10),
        ...duhingeSuppliers.map((s) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE8F5E9),
                  child: Icon(Icons.verified, color: Color(0xFF2E7D32)),
                ),
                title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${rn ? s.productRn : s.productFr}\n📍 ${s.location} · ${s.status}'),
                isThreeLine: true,
              ),
            )),
      ],
    );
  }
}

class DuhingeMarketScreen extends StatelessWidget {
  final bool isKirundi;
  const DuhingeMarketScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'AMAKURU Y’AMASOKO N’IBICIRO' : 'PRIX & INFORMATIONS COMMERCIALES',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF3E2723)),
        ),
        const SizedBox(height: 10),
        ...duhingeMarkets.map((m) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(rn ? m.cropRn : m.cropFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5, color: Color(0xFF4E342E))),
                    const SizedBox(height: 6),
                    Text(rn ? m.infoRn : m.infoFr, style: const TextStyle(fontSize: 13.5, height: 1.35)),
                    const SizedBox(height: 6),
                    Text(m.source, style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}
