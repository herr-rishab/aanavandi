// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets

import 'package:flutter/services.dart'
    show rootBundle, Clipboard, ClipboardData;
import 'package:flutter/foundation.dart' show compute;
import 'package:url_launcher/url_launcher.dart';

/* ───────────────────────────── Asset path (required) ─────────────────────────────
   Place your big xml at: assets/sql/sql5.xml
   Ensure pubspec.yaml declares:
     flutter:
       assets:
         - assets/sql/sql5.xml
--------------------------------------------------------------------------------- */
const String kSqlAssetPath = 'assets/sql/sql5.xml';
const String kLogoUrl =
    'https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/LOGO%20(1).png';

/* ----------------------------- Shared palette ----------------------------- */

class K {
  static const Color red = Color(0xFFE53935);
  static const Color redDark = Color(0xFFC62828);
  static const Color bg = Color(0xFFF6F7FB);
  static const Color card = Colors.white;
  static const Color text = Color(0xFF1B1B1B);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color border = Color(0xFFE6E8EE);
  static const Color pill = Color(0xFFF3F4F6);
  static const Color sheetDivider = Color(0xFFE9ECF2);

  // skeleton
  static const Color skeleton = Color(0xFFEFF1F5);

  // green for dial icons
  static const Color green = Color(0xFF16A34A);
}

class T {
  static const h1 =
  TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: K.text);
  static const title =
  TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: K.text);
  static const body = TextStyle(fontSize: 15, color: K.text);
  static const smallMuted = TextStyle(fontSize: 12, color: K.textMuted);
  static const chip =
  TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: K.text);
  static const button =
  TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white);
  static const label =
  TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: K.textMuted);
}

/* --------------------------------- Models -------------------------------- */

class _HelplineCategory {
  final String id; // services._id (e.g., 999967)
  final String title; // services.starting_time (e.g., "KOLLAM BUS STATIONS")
  final List<_ContactEntry> entries;

  _HelplineCategory(
      {required this.id, required this.title, required this.entries});
}

class _ContactEntry {
  final String label; // e.g., "KOTTARAKKARA"
  final String value; // original value (e.g., "04742452622", or "EMAIL: ...")
  final String? telUri; // "tel:+91471..." if number detected, else null

  _ContactEntry(
      {required this.label, required this.value, required this.telUri});
}

/* ------------------------------ XML parser ------------------------------- */

class _EmbeddedSqlParser {
  static Iterable<String> _extractStatements(String xml) sync* {
    const open = '<statement>';
    const close = '</statement>';
    int i = 0;
    while (true) {
      final a = xml.indexOf(open, i);
      if (a == -1) break;
      final b = xml.indexOf(close, a + open.length);
      if (b == -1) break;
      final inner = xml.substring(a + open.length, b).trim();
      if (inner.isNotEmpty) yield inner;
      i = b + close.length;
    }
  }

  static List<Map<String, String>> parseServices(String xml) {
    final out = <Map<String, String>>[];
    for (final st in _extractStatements(xml)) {
      final up = st.toUpperCase();
      if (!up.contains('INSERT INTO') || !up.contains('SERVICES')) continue;
      final parsed = _parseInsert(st, tableName: 'services');
      if (parsed == null) continue;

      final cols = parsed.$1;
      final vals = parsed.$2;

      final defaultCols = [
        '_id',
        'starting_time',
        'bus_type',
        'type',
        'a1',
        'tripId',
        'a2',
        'a3',
        'a4',
        'a5',
        'p1',
        'p2',
        'p3',
        'p4',
        'p5',
        'p6',
        'p7',
        'p8',
        'p9',
        'p10',
        'p11',
        'p12',
        'p13',
        'p14',
        'p15',
        'p16',
        'p17',
        'p18',
        'p19',
        'bor1',
        'bor2',
        'picture',
      ];
      final colList = cols.isEmpty ? defaultCols : cols;

      String gi(String k) {
        final idx = colList
            .indexWhere((c) => c.trim().toUpperCase() == k.toUpperCase());
        return (idx >= 0 && idx < vals.length) ? vals[idx].trim() : '';
      }

      final m = <String, String>{
        '_id': gi('_id').isNotEmpty ? gi('_id') : gi('_ID'),
        'starting_time': gi('starting_time'),
        'bus_type': gi('bus_type'),
        'type': gi('type'),
      };

      // a1..a5 and p1..p19
      for (final key in ['a1', 'a2', 'a3', 'a4', 'a5']) {
        m[key] = gi(key);
      }
      for (int i = 1; i <= 19; i++) {
        m['p$i'] = gi('p$i');
      }

      out.add(m);
    }
    return out;
  }

  static (List<String>, List<String>)? _parseInsert(String stmt,
      {required String tableName}) {
    final s = stmt.trim();
    final up = s.toUpperCase();
    final tUp = tableName.toUpperCase();
    final intoIdx = up.indexOf('INSERT INTO');
    if (intoIdx == -1) return null;
    final tblIdx = up.indexOf(tUp, intoIdx);
    if (tblIdx == -1) return null;

    final valuesIdx = up.indexOf('VALUES', tblIdx);
    if (valuesIdx == -1) return null;

    // optional columns
    final openAfterTbl = s.indexOf('(', tblIdx + tUp.length);
    int colsEnd = -1;
    List<String> cols = const [];
    if (openAfterTbl != -1 && openAfterTbl < valuesIdx) {
      colsEnd = _findMatchingParen(s, openAfterTbl);
      if (colsEnd != -1) {
        final colsPart = s.substring(openAfterTbl + 1, colsEnd);
        cols = _splitCsv(colsPart).map((e) => e.trim()).toList();
      }
    }

    // values(...)
    final openVals = s.indexOf('(', valuesIdx);
    if (openVals == -1) return null;
    final closeVals = _findMatchingParen(s, openVals);
    if (closeVals == -1) return null;
    final valsPart = s.substring(openVals + 1, closeVals);
    final vals = _splitSqlValues(valsPart);

    return (cols, vals);
  }

  static int _findMatchingParen(String s, int openIdx) {
    int depth = 0;
    for (int i = openIdx; i < s.length; i++) {
      final c = s[i];
      if (c == '(') depth++;
      if (c == ')') {
        depth--;
        if (depth == 0) return i;
      }
    }
    return -1;
  }

  static List<String> _splitCsv(String s) =>
      s.split(',').map((e) => e.trim()).toList();

  static List<String> _splitSqlValues(String s) {
    final out = <String>[];
    final buf = StringBuffer();
    bool inQuotes = false;

    for (int i = 0; i < s.length; i++) {
      final c = s[i];
      if (c == '\'') {
        if (inQuotes && i + 1 < s.length && s[i + 1] == '\'') {
          buf.write('\'');
          i++;
        } else {
          inQuotes = !inQuotes;
        }
      } else if (c == ',' && !inQuotes) {
        out.add(_cleanSqlToken(buf.toString()));
        buf.clear();
      } else {
        buf.write(c);
      }
    }
    out.add(_cleanSqlToken(buf.toString()));
    return out;
  }

  static String _cleanSqlToken(String t) {
    var v = t.trim();
    if (v.startsWith("'") && v.endsWith("'") && v.length >= 2) {
      v = v.substring(1, v.length - 1);
    }
    if (v.toUpperCase() == 'NULL') return '';
    return v;
  }
}

/* ------------------------------ Isolate task ------------------------------ */

Future<List<Map<String, String>>> _parseServicesIsolate(String xml) async {
  return compute(_EmbeddedSqlParser.parseServices, xml);
}

/* --------------------------------- Widget -------------------------------- */

class HelplinePage extends StatefulWidget {
  const HelplinePage({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<HelplinePage> createState() => _HelplinePageState();
}

class _HelplinePageState extends State<HelplinePage> {
  bool _ready = false;
  String? _error;
  List<_HelplineCategory> _busStations = const [];
  List<_HelplineCategory> _general = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      // tiny delay to allow first frame → avoids “stuck loader” feeling
      await Future.delayed(const Duration(milliseconds: 1));
      final xml = await rootBundle.loadString(kSqlAssetPath);
      final services = await _withTimeout(
          _parseServicesIsolate(xml), const Duration(seconds: 12));

      if (!mounted) return;
      if (services == null || services.isEmpty) {
        setState(() {
          _error = 'No data parsed. Verify $kSqlAssetPath.';
          _ready = true;
        });
        return;
      }

      // Filter helpline services (by bus_type == HELPLINE or id 9999xx)
      final helplines = services.where((m) {
        final bt = (m['bus_type'] ?? '').toUpperCase();
        final id = (m['_id'] ?? '');
        return bt == 'HELPLINE' || id.startsWith('9999');
      }).toList();

      // Map to categories
      final cats = helplines
          .map(_mapToCategory)
          .where((c) => c.entries.isNotEmpty || c.title.trim().isNotEmpty)
          .toList();

      // Split into "Bus Stations" first vs General
      final stations = <_HelplineCategory>[];
      final general = <_HelplineCategory>[];

      for (final c in cats) {
        final title = c.title.toUpperCase();
        final isStation = title.contains('BUS STATIONS') ||
            title.startsWith('KSRTC BANGALORE') ||
            title.startsWith('KSRTC MYSORE') ||
            title.startsWith('KSRTC COIMBATORE');
        if (isStation) {
          stations.add(c);
        } else {
          general.add(c);
        }
      }

      stations.sort((a, b) => a.title.compareTo(b.title));
      general.sort((a, b) => a.title.compareTo(b.title));

      setState(() {
        _busStations = stations;
        _general = general;
        _ready = true;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load helpline numbers: $e';
        _ready = true;
      });
    }
  }

  Future<T?> _withTimeout<T>(Future<T> f, Duration d) async {
    try {
      return await f.timeout(d);
    } catch (_) {
      return null;
    }
  }

  _HelplineCategory _mapToCategory(Map<String, String> row) {
    final id = (row['_id'] ?? '').trim();
    final title = (row['starting_time'] ?? '').trim();

    // Gather a1..a5 & p1..p19
    final raw = <String>[];
    for (final k in ['a1', 'a2', 'a3', 'a4', 'a5']) {
      final v = (row[k] ?? '').trim();
      if (v.isNotEmpty) raw.add(v);
    }
    for (int i = 1; i <= 19; i++) {
      final v = (row['p$i'] ?? '').trim();
      if (v.isNotEmpty) raw.add(v);
    }

    final entries = <_ContactEntry>[];
    for (final line in raw) {
      // Expected formats:
      // "PLACE : 0471..." | "PLACE - 0471..." | "0471..." | "EMAIL: abc@..."
      String label = '';
      String value = line;

      final sepIdx = line.indexOf(':');
      final dashIdx = line.indexOf(' - ');
      if (sepIdx != -1) {
        label = line.substring(0, sepIdx).trim();
        value = line.substring(sepIdx + 1).trim();
      } else if (dashIdx != -1) {
        label = line.substring(0, dashIdx).trim();
        value = line.substring(dashIdx + 3).trim();
      }

      // Try to extract number for tel:
      final tel = _extractTel(value);
      entries.add(_ContactEntry(
        label: label.isEmpty ? 'Contact' : label.toUpperCase(),
        value: value,
        telUri: tel,
      ));
    }

    return _HelplineCategory(id: id, title: title, entries: entries);
  }

  String? _extractTel(String s) {
    // Keep + and digits, drop others, then validate minimal length
    final cleaned = s.replaceAll(RegExp(r'[^+\d]'), '');
    final digits = cleaned.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length >= 5) {
      // Retain leading + if present originally
      final hasPlus = cleaned.startsWith('+');
      final tel = hasPlus ? '+$digits' : digits;
      return 'tel:$tel';
    }
    return null;
  }

  Future<void> _call(String telUri, {String? fallbackCopy}) async {
    try {
      final uri = Uri.parse(telUri);
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        if (fallbackCopy != null) {
          await Clipboard.setData(ClipboardData(text: fallbackCopy));
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Number copied to clipboard')),
            );
          }
        }
      }
    } catch (_) {
      if (fallbackCopy != null) {
        await Clipboard.setData(ClipboardData(text: fallbackCopy));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Number copied to clipboard')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.width ?? MediaQuery.sizeOf(context).width;
    final h = widget.height ?? MediaQuery.sizeOf(context).height;

    final themeM3 = Theme.of(context).copyWith(useMaterial3: true);

    return SizedBox(
      width: w,
      height: h,
      child: Theme(
        data: themeM3,
        child: Scaffold(
          backgroundColor: K.bg,
          body: SafeArea(
            child: Column(
              children: [
                // Top bar: Back + "Helpline Numbers" + small logo (top-right)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.maybePop(context),
                        icon:
                        const Icon(Icons.arrow_back_rounded, color: K.text),
                        tooltip: 'Back',
                      ),
                      const SizedBox(width: 6),
                      const Text('Helpline Numbers', style: T.h1),
                      const Spacer(),
                      // Small brand logo on the right
                      Image.network(
                        kLogoUrl,
                        height: 28,
                        width: 28,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: !_ready
                      ? const _LoadingSkeleton()
                      : (_error != null
                      ? _ErrorState(msg: _error!)
                      : (_busStations.isEmpty && _general.isEmpty
                      ? const _EmptyState()
                      : ListView(
                    padding:
                    const EdgeInsets.fromLTRB(16, 6, 16, 16),
                    children: [
                      if (_busStations.isNotEmpty) ...[
                        const _SectionHeader(
                            title: 'Bus Stations'),
                        const SizedBox(height: 8),
                        ..._busStations.map(
                              (c) => _HelplineCard(
                            cat: c,
                            onTap: () => _openCategory(c),
                            isBusStation: true,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      if (_general.isNotEmpty) ...[
                        const _SectionHeader(title: 'General'),
                        const SizedBox(height: 8),
                        ..._general.map(
                              (c) => _HelplineCard(
                            cat: c,
                            onTap: () => _openCategory(c),
                          ),
                        ),
                      ],
                    ],
                  ))),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openCategory(_HelplineCategory cat) {
    final entries = cat.entries
        .where((e) => e.label.isNotEmpty || e.value.isNotEmpty)
        .toList();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return FractionallySizedBox(
          heightFactor: entries.length <= 6 ? 0.6 : 0.85,
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                      color: K.sheetDivider,
                      borderRadius: BorderRadius.circular(999)),
                ),
                const SizedBox(height: 12),

                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(cat.title,
                            style: T.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // List of contacts (numbers bordered; dial icon green)
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                    itemCount: entries.length,
                    separatorBuilder: (_, __) =>
                    const Divider(height: 0, color: K.sheetDivider),
                    itemBuilder: (_, i) {
                      final e = entries[i];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        title: Text(
                          e.label,
                          style: T.body,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: K.border),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              e.value,
                              style: T.body,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        trailing: e.telUri != null
                            ? IconButton(
                          icon: const Icon(Icons.call_rounded,
                              color: K.green),
                          onPressed: () =>
                              _call(e.telUri!, fallbackCopy: e.value),
                          tooltip: 'Call',
                        )
                            : null,
                        onTap: () {
                          if (e.telUri != null) {
                            _call(e.telUri!, fallbackCopy: e.value);
                          } else {
                            Clipboard.setData(ClipboardData(text: e.value));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Copied')),
                            );
                          }
                        },
                      );
                    },
                  ),
                ),

                // Close
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: K.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text('Close', style: T.button),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/* -------------------------------- Pieces -------------------------------- */

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(title, style: T.label.copyWith(fontSize: 13));
  }
}

class _HelplineCard extends StatelessWidget {
  const _HelplineCard({
    required this.cat,
    required this.onTap,
    this.isBusStation = false,
  });
  final _HelplineCategory cat;
  final VoidCallback onTap;
  final bool isBusStation;

  @override
  Widget build(BuildContext context) {
    final count = cat.entries.length;

    // ❌ Border around the Bus Station title removed completely.
    final Widget titleWidget = Text(
      cat.title,
      style: T.title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: K.card,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: K.border),
            ),
            child: Row(
              children: [
                Expanded(child: titleWidget),
                const SizedBox(width: 10),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                      color: K.pill, borderRadius: BorderRadius.circular(999)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.call_outlined, size: 16, color: K.green),
                      const SizedBox(width: 6),
                      Text('$count', style: T.chip),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ------------------------------ Loading skeleton ------------------------------ */

class _LoadingSkeleton extends StatefulWidget {
  const _LoadingSkeleton();
  @override
  State<_LoadingSkeleton> createState() => _LoadingSkeletonState();
}

class _LoadingSkeletonState extends State<_LoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 900))
    ..repeat(reverse: true);
  late final Animation<double> _alpha = Tween(begin: 0.4, end: 1.0)
      .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _alpha,
      builder: (_, __) {
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          itemBuilder: (_, i) =>
              Opacity(opacity: _alpha.value, child: _skeletonCard()),
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemCount: 6,
        );
      },
    );
  }

  Widget _skeletonLine({double h = 12, double w = double.infinity}) =>
      Container(
        height: h,
        width: w,
        decoration: BoxDecoration(
            color: K.skeleton, borderRadius: BorderRadius.circular(6)),
      );

  Widget _skeletonCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: K.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: K.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _skeletonLine(h: 16, w: 240),
          const SizedBox(height: 10),
          Row(
            children: [
              _skeletonLine(h: 12, w: 140),
              const Spacer(),
              _skeletonLine(h: 28, w: 54),
            ],
          ),
        ],
      ),
    );
  }
}

/* -------------------------------- States -------------------------------- */

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.msg});
  final String msg;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 48, color: K.redDark),
            const SizedBox(height: 12),
            const Text('Couldn’t load helpline numbers', style: T.title),
            const SizedBox(height: 6),
            Text(msg, style: T.smallMuted, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.support_agent_rounded, size: 48, color: K.textMuted),
            SizedBox(height: 12),
            Text('No helpline numbers found', style: T.title),
            SizedBox(height: 6),
            Text('Please verify XML data.',
                style: T.smallMuted, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
