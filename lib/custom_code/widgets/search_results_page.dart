// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets
import 'dart:ui' as ui show TextDirection;
import 'package:flutter/services.dart' show rootBundle;

/* ----------------------------- Palette & Text ----------------------------- */

class K {
  static const Color red = Color(0xFFE53935);
  static const Color redDark = Color(0xFFC62828);
  static const Color bg = Color(0xFFF6F7FB);
  static const Color card = Colors.white;
  static const Color text = Color(0xFF1B1B1B);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color border = Color(0xFFE6E8EE);
  static const Color pill = Color(0xFFF3F4F6);

  // subtle pulse skeleton fill
  static const Color skeleton = Color(0xFFEFF1F5);
}

class T {
  static const title =
  TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: K.text);
  static const body = TextStyle(fontSize: 15, color: K.text);
  static const smallMuted = TextStyle(fontSize: 12, color: K.textMuted);
  static const fare =
  TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: K.red);
  static const time =
  TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: K.text);
  static const chip =
  TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: K.text);
}

/* ------------------------------ Assets / Consts --------------------------- */

const String kSqlAssetPath = 'assets/sql/sql5.xml';
const String kLogoUrl =
    'https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/LOGO%20(1).png';

/* --------------------------------- Models -------------------------------- */

class FareRule {
  final String id; // _ID
  final String fareId;
  final String tripId;
  final String tripName;
  final String busType;
  final String orginId;
  final String origin;
  final String destinationId;
  final String destination;
  final String startingTime; // HH:mm
  final String endingTime;

  FareRule({
    required this.id,
    required this.fareId,
    required this.tripId,
    required this.tripName,
    required this.busType,
    required this.orginId,
    required this.origin,
    required this.destinationId,
    required this.destination,
    required this.startingTime,
    required this.endingTime,
  });
}

class FareAttr {
  final String fareId;
  final String priceRaw; // e.g. "FARE - 349"
  FareAttr({required this.fareId, required this.priceRaw});
}

class ServiceStops {
  final String serviceId;
  final String title; // "16:25 : PALAKKAD - THIRUVANANTHAPURAM ..."
  final String busType;
  final List<_Stop> stops; // parsed a1..a5, p1..p19

  ServiceStops({
    required this.serviceId,
    required this.title,
    required this.busType,
    required this.stops,
  });
}

class _Stop {
  final String name; // place uppercased
  final String label; // original "PLACE - 08:00 PM"
  final String timeLabel; // "08:00 PM" (could be empty)
  final String time24; // "20:00" if parsed, else ""
  _Stop({
    required this.name,
    required this.label,
    required this.timeLabel,
    required this.time24,
  });
}

/* ------------------------------ Inline parser ---------------------------- */

class _EmbeddedSqlParser {
  static (List<String>, List<String>)? parseInsert(
      String stmt, String tableName) {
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
        cols = colsPart.split(',').map((e) => e.trim()).toList();
      }
    }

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

  static _Stop parseStop(String s) {
    final parts = s.split(RegExp(r'\s*-\s*'));
    String place = parts.first.trim().toUpperCase();
    String timeLabel = parts.length > 1 ? parts.last.trim() : '';
    String time24 = to24(timeLabel);
    return _Stop(
        name: place, label: s.trim(), timeLabel: timeLabel, time24: time24);
  }

  static String to24(String label) {
    final m = RegExp(r'^(\d{1,2}):(\d{2})\s*([AP]M)$', caseSensitive: false)
        .firstMatch(label);
    if (m == null) return '';
    int hh = int.tryParse(m.group(1)!) ?? 0;
    final mm = int.tryParse(m.group(2)!) ?? 0;
    final ap = m.group(3)!.toUpperCase();
    if (ap == 'AM') {
      if (hh == 12) hh = 0;
    } else {
      if (hh != 12) hh += 12;
    }
    final h = hh.toString().padLeft(2, '0');
    final mins = mm.toString().padLeft(2, '0');
    return '$h:$mins';
  }
}

extension on String {
  bool equalsIgnoreCase(String other) => toUpperCase() == other.toUpperCase();
}

/* ------------------------------ Session cache ----------------------------- */

class _DataCache {
  static bool ready = false;
  static List<FareRule> rules = const [];
  static List<FareAttr> fares = const [];
  static Map<String, ServiceStops> services = const {};
  static Map<String, String> fareMap = const {};
  static final Map<String, List<_CardModel>> routeCache = {};
  static void store({
    required List<FareRule> r,
    required List<FareAttr> f,
    required Map<String, ServiceStops> s,
    required Map<String, String> fm,
  }) {
    rules = r;
    fares = f;
    services = s;
    fareMap = fm;
    ready = true;
  }

  static String key(String from, String to) =>
      '${from.toUpperCase()}→${to.toUpperCase()}';
}

/* --------------------------------- UI Page -------------------------------- */

class SearchResultsPage extends StatefulWidget {
  const SearchResultsPage({
    super.key,
    this.width,
    this.height,
    this.from,
    this.to,
    this.busType, // "ALL" or exact
  });

  final double? width;
  final double? height;
  final String? from;
  final String? to;
  final String? busType;

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage>
    with TickerProviderStateMixin {
  bool _loading = true;
  String? _error;

  List<FareRule> _rules = const [];
  List<FareAttr> _fares = const [];
  Map<String, ServiceStops> _serviceById = const {}; // _ID -> service row

  // Cached base results + fare map
  List<_CardModel> _baseResults = const [];
  Map<String, String> _fareMap = const {}; // Fare_ID -> "₹price"

  // filters
  _DepWindow _depWindow = _DepWindow.any;
  _SortKey _sortKey = _SortKey.dep;
  String _busFilterUI = 'ALL';
  bool _filterAC = false;
  bool _filterNonAC = false;

  // convenience
  String get fromPlace => (widget.from ?? '').trim();
  String get toPlace => (widget.to ?? '').trim();
  String get busType => (widget.busType ?? 'ALL').trim();

  // ---- comparators ----
  static int _cmpHHmm(String a, String b) {
    final va = _validHHmm(a);
    final vb = _validHHmm(b);
    if (!va && !vb) return 0;
    if (!va) return 1;
    if (!vb) return -1;
    return _toMinutes(a).compareTo(_toMinutes(b));
  }

  static int _cmpDur(String a, String b) {
    int toMin(String s) {
      final m = RegExp(r'(\d+)h(?:\s*(\d+)m)?').firstMatch(s);
      if (m == null) return 1 << 30;
      final h = int.tryParse(m.group(1) ?? '') ?? 0;
      final mm = int.tryParse(m.group(2) ?? '') ?? 0;
      return h * 60 + mm;
    }

    return toMin(a).compareTo(toMin(b));
  }

  static int _cmpPrice(String a, String b) {
    int p(String s) {
      final m = RegExp(r'(\d+)').firstMatch(s);
      return m == null ? 1 << 30 : int.parse(m.group(1)!);
    }

    return p(a).compareTo(p(b));
  }

  @override
  void initState() {
    super.initState();
    _busFilterUI = busType.isEmpty ? 'ALL' : busType.toUpperCase();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    // If we've already parsed this session, fill instantly
    if (_DataCache.ready) {
      _rules = _DataCache.rules;
      _fares = _DataCache.fares;
      _serviceById = _DataCache.services;
      _fareMap = _DataCache.fareMap;

      // Route-level memo
      final k = _DataCache.key(fromPlace, toPlace);
      _baseResults = _DataCache.routeCache[k] ?? _buildBaseResults();
      _DataCache.routeCache.putIfAbsent(k, () => _baseResults);

      setState(() => _loading = false);
      return;
    }

    // First run: parse once, but show results progressively
    try {
      final xml = await rootBundle.loadString(kSqlAssetPath);
      await _parseXmlStreaming(xml); // pushes partial results

      // Finalize and store in cache
      _fareMap = _makeFareMap(_fares);
      _baseResults = _buildBaseResults();
      _DataCache.store(
        r: _rules,
        f: _fares,
        s: _serviceById,
        fm: _fareMap,
      );
      _DataCache.routeCache[_DataCache.key(fromPlace, toPlace)] = _baseResults;

      if (mounted) setState(() => _loading = false);
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = 'Failed to load routes.';
        });
      }
    }
  }

  Future<void> _parseXmlStreaming(String xml) async {
    final rules = <FareRule>[];
    final fares = <FareAttr>[];
    final services = <ServiceStops>[];

    final f = fromPlace.toUpperCase();
    final t = toPlace.toUpperCase();

    // incremental for first run
    final Map<String, ServiceStops> servicesMap = {};
    final Map<String, String> fareMapLocal = {};
    final List<_CardModel> baseTemp = [];
    final Map<String, int> cardIndexByServiceId = {};

    void pushUI() {
      if (!mounted) return;
      setState(() {
        _serviceById = Map.of(servicesMap);
        _fareMap = Map.of(fareMapLocal);
        _baseResults = List.of(baseTemp);
        if (_baseResults.isNotEmpty) _loading = false;
      });
    }

    void updateCardPriceByFareId(String fareId) {
      for (var i = 0; i < baseTemp.length; i++) {
        final c = baseTemp[i];
        if (c.fareId == fareId) {
          final np = fareMapLocal[fareId] ?? c.price;
          baseTemp[i] = _CardModel(
            id: c.id,
            fareId: c.fareId,
            tripName: c.tripName,
            busType: c.busType,
            origin: c.origin,
            destination: c.destination,
            dep: c.dep,
            arr: c.arr,
            dur: c.dur,
            price: np,
          );
        }
      }
    }

    void updateCardTimingByService(String sid) {
      final idx = cardIndexByServiceId[sid];
      if (idx == null) return;
      final c = baseTemp[idx];
      final svc = servicesMap[sid];
      if (svc == null) return;

      String arr = c.arr;
      String dur = c.dur;

      final slice = _sliceForward(svc.stops, from: f, to: t);
      if (slice.isNotEmpty) {
        arr = slice.last.time24.isNotEmpty
            ? slice.last.time24
            : _guess24(slice.last.timeLabel);
        final dep24 = c.dep.trim();
        if (_validHHmm(dep24) && _validHHmm(arr)) {
          final minutes = _diffMinutes(dep24, arr);
          final h = minutes ~/ 60;
          final m = minutes % 60;
          dur = m == 0 ? '${h}h' : '${h}h ${m}m';
        }
      }

      baseTemp[idx] = _CardModel(
        id: c.id,
        fareId: c.fareId,
        tripName: c.tripName,
        busType: c.busType,
        origin: c.origin,
        destination: c.destination,
        dep: c.dep,
        arr: _validHHmm(arr) ? arr : c.arr,
        dur: dur,
        price: c.price,
      );
    }

    const open = '<statement>';
    const close = '</statement>';
    int i = 0;
    int lastPush = DateTime.now().millisecondsSinceEpoch;

    while (true) {
      final a = xml.indexOf(open, i);
      if (a == -1) break;
      final b = xml.indexOf(close, a + open.length);
      if (b == -1) break;
      final st = xml.substring(a + open.length, b).trim();
      i = b + close.length;
      if (st.isEmpty) continue;

      final up = st.toUpperCase();

      if (up.contains('INSERT INTO') && up.contains('TBL_FARERULES')) {
        final parsedIns = _EmbeddedSqlParser.parseInsert(st, 'TBL_FARERULES');
        if (parsedIns != null) {
          final cols = parsedIns.$1;
          final vals = parsedIns.$2;
          final defaultCols = [
            '_ID',
            'Fare_ID',
            'Trip_ID',
            'Trip_Name',
            'Bus_Type',
            'Orgin_ID',
            'ORGIN',
            'Destination_ID',
            'DESTINATION',
            'starting_time',
            'ending_time'
          ];
          final colList = cols.isEmpty ? defaultCols : cols;
          String gi(String k) {
            final idx = colList.indexWhere((c) => c.equalsIgnoreCase(k));
            return (idx >= 0 && idx < vals.length) ? vals[idx] : '';
          }

          final rule = FareRule(
            id: gi('_ID'),
            fareId: gi('Fare_ID'),
            tripId: gi('Trip_ID'),
            tripName: gi('Trip_Name'),
            busType: gi('Bus_Type'),
            orginId: gi('Orgin_ID'),
            origin: gi('ORGIN'),
            destinationId: gi('Destination_ID'),
            destination: gi('DESTINATION'),
            startingTime: gi('starting_time'),
            endingTime: gi('ending_time'),
          );
          rules.add(rule);

          final okFrom = rule.orginId.toUpperCase().contains(f);
          final okTo = rule.destinationId.toUpperCase().contains(t);
          if (okFrom && okTo) {
            final price = fareMapLocal[rule.fareId] ?? '—';
            String arr = '—';
            String dur = '—';

            final svc = servicesMap[rule.id];
            if (svc != null) {
              final slice = _sliceForward(svc.stops, from: f, to: t);
              if (slice.isNotEmpty) {
                arr = slice.last.time24.isNotEmpty
                    ? slice.last.time24
                    : _guess24(slice.last.timeLabel);
                final dep24 = rule.startingTime.trim();
                if (_validHHmm(dep24) && _validHHmm(arr)) {
                  final minutes = _diffMinutes(dep24, arr);
                  final h = minutes ~/ 60;
                  final m = minutes % 60;
                  dur = m == 0 ? '${h}h' : '${h}h ${m}m';
                }
              }
            }

            final card = _CardModel(
              id: rule.id,
              fareId: rule.fareId,
              tripName: rule.tripName,
              busType: rule.busType,
              origin: rule.origin,
              destination: rule.destination,
              dep: _normHHmm(rule.startingTime),
              arr: _validHHmm(arr) ? _normHHmm(arr) : '—',
              dur: dur,
              price: price,
            );
            cardIndexByServiceId[rule.id] = baseTemp.length;
            baseTemp.add(card);
          }
        }
      } else if (up.contains('INSERT INTO') && up.contains('FARE_ATTRIBUTES')) {
        final parsedIns = _EmbeddedSqlParser.parseInsert(st, 'Fare_Attributes');
        if (parsedIns != null) {
          final cols = parsedIns.$1;
          final vals = parsedIns.$2;
          final defaultCols = ['_ID', 'Fare_ID', 'Price'];
          final colList = cols.isEmpty ? defaultCols : cols;

          String fareId = '';
          String price = '';
          for (int i = 0; i < colList.length && i < vals.length; i++) {
            final c = colList[i].trim();
            final v = vals[i];
            if (c.equalsIgnoreCase('Fare_ID')) fareId = v;
            if (c.equalsIgnoreCase('Price')) price = v;
          }
          if (fareId.isNotEmpty) {
            final m = RegExp(r'(\d+)').firstMatch(price)?.group(1) ?? '';
            fareMapLocal[fareId] = m.isEmpty ? '—' : '₹$m';
            updateCardPriceByFareId(fareId);
            fares.add(FareAttr(fareId: fareId, priceRaw: price));
          }
        }
      } else if (up.contains('INSERT INTO') && up.contains('SERVICES')) {
        final parsedIns = _EmbeddedSqlParser.parseInsert(st, 'services');
        if (parsedIns != null) {
          final cols = parsedIns.$1;
          final vals = parsedIns.$2;
          final def = [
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
          final colList = cols.isEmpty ? def : cols;

          String gi(String k) {
            final idx = colList.indexWhere((c) => c.equalsIgnoreCase(k));
            return (idx >= 0 && idx < vals.length) ? vals[idx] : '';
          }

          final sid = gi('_id');
          final title = gi('starting_time');
          final btype = gi('bus_type');
          final rawPoints = <String>[
            gi('a1'),
            gi('a2'),
            gi('a3'),
            gi('a4'),
            gi('a5'),
            gi('p1'),
            gi('p2'),
            gi('p3'),
            gi('p4'),
            gi('p5'),
            gi('p6'),
            gi('p7'),
            gi('p8'),
            gi('p9'),
            gi('p10'),
            gi('p11'),
            gi('p12'),
            gi('p13'),
            gi('p14'),
            gi('p15'),
            gi('p16'),
            gi('p17'),
            gi('p18'),
            gi('p19'),
          ].where((e) => e.trim().isNotEmpty).toList();

          final stops = rawPoints.map(_EmbeddedSqlParser.parseStop).toList();
          servicesMap[sid] = ServiceStops(
              serviceId: sid, title: title, busType: btype, stops: stops);

          // update any existing card that needs arr/dur
          updateCardTimingByService(sid);
        }
      }

      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - lastPush > 18) {
        lastPush = now;
        pushUI();
        await Future.delayed(Duration.zero);
      }
    }

    // finalize containers for this state
    _rules = rules;
    _fares = fares;
    _serviceById = Map.of(servicesMap);
    _fareMap = Map.of(fareMapLocal);
    _baseResults = List.of(baseTemp);
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.width ?? MediaQuery.sizeOf(context).width;
    final h = widget.height ?? MediaQuery.sizeOf(context).height;

    final allResults =
    (!_loading && _error == null) ? _baseResults : const <_CardModel>[];
    final filtered = _applyFilters(allResults);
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
                // -------- App Bar --------
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                  child: SizedBox(
                    height: 56,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            onPressed: () => Navigator.maybePop(context),
                            iconSize: 30,
                            icon: const Icon(Icons.chevron_left_rounded,
                                color: K.text),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${_titleCase(fromPlace.isEmpty ? "From" : fromPlace)} → ${_titleCase(toPlace.isEmpty ? "To" : toPlace)}',
                              style: T.title.copyWith(fontSize: 14),
                              maxLines: 1,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 1),
                            Text(
                              '${filtered.length} Buses',
                              style: T.smallMuted.copyWith(fontSize: 11),
                              maxLines: 1,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        // Small logo on the top right in app bar
                        Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Image.network(
                              kLogoUrl,
                              height: 28,
                              width: 28,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // -------- Filters row (AC & Non-AC first) --------
                if (!_loading && _error == null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        children: [
                          _QuickTogglePill(
                            selected: _filterAC,
                            label: 'AC',
                            idleIcon: Icons.ac_unit_rounded,
                            onTap: () => setState(() => _filterAC = !_filterAC),
                          ),
                          const SizedBox(width: 8),
                          _QuickTogglePill(
                            selected: _filterNonAC,
                            label: 'Non-AC',
                            idleIcon: Icons.mode_fan_off_rounded,
                            onTap: () =>
                                setState(() => _filterNonAC = !_filterNonAC),
                          ),
                          const SizedBox(width: 8),
                          _FilterChipButton(
                            icon: Icons.access_time_rounded,
                            label: _depWindowLabel(_depWindow),
                            onTap: () => _showDepartureTimeSheet(context),
                          ),
                          const SizedBox(width: 8),
                          _FilterChipButton(
                            icon: Icons.sort_rounded,
                            label: 'Sort',
                            onTap: () => _showSortSheet(context),
                          ),
                          const SizedBox(width: 8),
                          _FilterChipButton(
                            icon: Icons.directions_bus_rounded,
                            label: _busFilterUI == 'ALL'
                                ? 'All buses'
                                : _fullBusName(_busFilterUI),
                            onTap: () => _showBusTypeSheet(
                              context: context,
                              selected: _busFilterUI,
                              onSelected: (v) => setState(
                                      () => _busFilterUI = v.toUpperCase()),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // -------- Results / loader / error --------
                Expanded(
                  child: _loading
                      ? const _LoadingSkeleton()
                      : (_error != null
                      ? _ErrorState(msg: _error!)
                      : (filtered.isEmpty
                      ? const _EmptyState()
                      : ListView.separated(
                    padding:
                    const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    physics: const BouncingScrollPhysics(),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) =>
                    const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final r = filtered[i];
                      return _ResultCard(
                        r: r,
                        onTap: () => _showRouteSheet(
                          context: context,
                          model: r,
                          fromPlace: fromPlace,
                          toPlace: toPlace,
                        ),
                      );
                    },
                  ))),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /* ---------------------------- Helpers & Filters -------------------------- */

  Map<String, String> _makeFareMap(List<FareAttr> fa) {
    final fareMap = <String, String>{};
    for (final f in fa) {
      final m = RegExp(r'(\d+)').firstMatch(f.priceRaw)?.group(1) ?? '';
      fareMap[f.fareId] = m.isEmpty ? '—' : '₹$m';
    }
    return fareMap;
  }

  List<_CardModel> _buildBaseResults() {
    final f = fromPlace.toUpperCase();
    final t = toPlace.toUpperCase();

    final matched = _rules.where((r) {
      final okFrom = r.orginId.toUpperCase().contains(f);
      final okTo = r.destinationId.toUpperCase().contains(t);
      return okFrom && okTo;
    }).toList();

    matched.sort((a, b) => _cmpHHmm(a.startingTime, b.startingTime));

    final out = <_CardModel>[];
    for (final r in matched) {
      final price = _fareMap[r.fareId] ?? '—';

      String arr = '—';
      String dur = '—';
      final svc = _serviceById[r.id];
      if (svc != null && svc.stops.isNotEmpty) {
        final slice = _sliceForward(svc.stops, from: f, to: t);
        if (slice.isNotEmpty) {
          arr = slice.last.time24.isNotEmpty
              ? slice.last.time24
              : _guess24(slice.last.timeLabel);
          final dep24 = r.startingTime.trim();
          if (_validHHmm(dep24) && _validHHmm(arr)) {
            final minutes = _diffMinutes(dep24, arr);
            final h = minutes ~/ 60;
            final m = minutes % 60;
            dur = m == 0 ? '${h}h' : '${h}h ${m}m';
          }
        }
      }

      out.add(_CardModel(
        id: r.id,
        fareId: r.fareId,
        tripName: r.tripName,
        busType: r.busType,
        origin: r.origin,
        destination: r.destination,
        dep: _normHHmm(r.startingTime),
        arr: _validHHmm(arr) ? _normHHmm(arr) : '—',
        dur: dur,
        price: price,
      ));
    }

    return out;
  }

  static bool _isAcType(String name) {
    final u = name.toUpperCase();
    if (u.contains('NON A/C') || u.contains('NON-AC') || u.contains('NON AC')) {
      return false;
    }
    return u.contains('A/C') ||
        RegExp(r'\bAC\b').hasMatch(u) ||
        u.contains('AIR CONDITION');
  }

  List<_CardModel> _applyFilters(List<_CardModel> list) {
    var v = List<_CardModel>.from(list);

    if (_busFilterUI != 'ALL') {
      final want = _busFilterUI.toUpperCase();
      v = v.where((e) => e.busType.toUpperCase() == want).toList();
    }

    if (_filterAC && !_filterNonAC) {
      v = v.where((e) => _isAcType(e.busType)).toList();
    } else if (!_filterAC && _filterNonAC) {
      v = v.where((e) => !_isAcType(e.busType)).toList();
    }

    v = v.where((e) {
      if (_depWindow == _DepWindow.any) return true;
      if (!_validHHmm(e.dep)) return true;
      final m = _toMinutes(e.dep);
      switch (_depWindow) {
        case _DepWindow.morning:
          return m >= 6 * 60 && m < 12 * 60;
        case _DepWindow.afternoon:
          return m >= 12 * 60 && m < 18 * 60;
        case _DepWindow.evening:
          return m >= 18 * 60 && m < 24 * 60;
        case _DepWindow.night:
          return m >= 0 && m < 6 * 60;
        case _DepWindow.any:
          return true;
      }
    }).toList();

    int cmp(_CardModel a, _CardModel b) {
      switch (_sortKey) {
        case _SortKey.dep:
          return _cmpHHmm(a.dep, b.dep);
        case _SortKey.arr:
          return _cmpHHmm(a.arr, b.arr);
        case _SortKey.dur:
          return _cmpDur(a.dur, b.dur);
        case _SortKey.price:
          return _cmpPrice(a.price, b.price);
      }
    }

    v.sort(cmp);
    return v;
  }

  // Apply all filters except "Bus type" (for accurate counts in the sheet)
  List<_CardModel> _applyFiltersExceptBusType(List<_CardModel> list) {
    var v = List<_CardModel>.from(list);

    if (_filterAC && !_filterNonAC) {
      v = v.where((e) => _isAcType(e.busType)).toList();
    } else if (!_filterAC && _filterNonAC) {
      v = v.where((e) => !_isAcType(e.busType)).toList();
    }

    v = v.where((e) {
      if (_depWindow == _DepWindow.any) return true;
      if (!_validHHmm(e.dep)) return true;
      final m = _toMinutes(e.dep);
      switch (_depWindow) {
        case _DepWindow.morning:
          return m >= 6 * 60 && m < 12 * 60;
        case _DepWindow.afternoon:
          return m >= 12 * 60 && m < 18 * 60;
        case _DepWindow.evening:
          return m >= 18 * 60 && m < 24 * 60;
        case _DepWindow.night:
          return m >= 0 && m < 6 * 60;
        case _DepWindow.any:
          return true;
      }
    }).toList();

    return v;
  }

  Map<_DepWindow, int> _countByWindow(List<_CardModel> list) {
    final map = {
      _DepWindow.morning: 0,
      _DepWindow.afternoon: 0,
      _DepWindow.evening: 0,
      _DepWindow.night: 0,
    };
    for (final e in list) {
      if (!_validHHmm(e.dep)) continue;
      final m = _toMinutes(e.dep);
      if (m >= 6 * 60 && m < 12 * 60) {
        map[_DepWindow.morning] = (map[_DepWindow.morning] ?? 0) + 1;
      } else if (m >= 12 * 60 && m < 18 * 60) {
        map[_DepWindow.afternoon] = (map[_DepWindow.afternoon] ?? 0) + 1;
      } else if (m >= 18 * 60 && m < 24 * 60) {
        map[_DepWindow.evening] = (map[_DepWindow.evening] ?? 0) + 1;
      } else if (m >= 0 && m < 6 * 60) {
        map[_DepWindow.night] = (map[_DepWindow.night] ?? 0) + 1;
      }
    }
    return map;
  }

  /* ----------------------------- Route bottom sheet ---------------------------- */

  void _showRouteSheet({
    required BuildContext context,
    required _CardModel model,
    required String fromPlace,
    required String toPlace,
  }) {
    final svc = _serviceById[model.id];
    final f = fromPlace.trim().toUpperCase();
    final t = toPlace.trim().toUpperCase();

    final stops = (svc?.stops ?? const <_Stop>[]);

    // Identify indices for searched source/destination within ALL stops
    final idxFrom = stops.indexWhere((s) => s.name.contains(f));
    final idxTo = stops.lastIndexWhere((s) => s.name.contains(t));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return FractionallySizedBox(
          heightFactor: 0.88,
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: K.border,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(height: 14),

                // Route title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    model.tripName,
                    style: T.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 10),

                // Timings row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(model.dep, style: T.time),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded,
                          size: 18, color: K.textMuted),
                      const SizedBox(width: 8),
                      Text(model.arr, style: T.time),
                      const SizedBox(width: 10),
                      Text(model.dur, style: T.smallMuted),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Bus type row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: K.pill,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _isAcType(model.busType)
                                ? Icons.ac_unit_rounded
                                : Icons.mode_fan_off_rounded,
                            size: 14,
                            color: K.textMuted,
                          ),
                          const SizedBox(width: 6),
                          Text(_fullBusName(model.busType),
                              style: T.smallMuted
                                  .copyWith(fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Route list: SHOW ALL STOPS, highlight searched source/destination in red
                Expanded(
                  child: (stops.isEmpty)
                      ? const _RouteNotFound()
                      : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    itemCount: stops.length,
                    itemBuilder: (_, i) {
                      final s = stops[i];
                      final isFirst = i == 0;
                      final isLast = i == stops.length - 1;
                      final highlight = (i == idxFrom) || (i == idxTo);

                      final timeToShow = s.time24.isNotEmpty
                          ? s.time24
                          : (s.timeLabel.isNotEmpty ? s.timeLabel : '—');

                      return _RouteRow(
                        isFirst: isFirst,
                        isLast: isLast,
                        name: _titleCase(s.name),
                        timeLabel: timeToShow,
                        highlight: highlight,
                      );
                    },
                  ),
                ),

                // Close
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 14),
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
                      child: const Text('Close',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w900)),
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

  /* ------------------------------ Bus type sheet --------------------------- */

  void _showBusTypeSheet({
    required BuildContext context,
    required String selected,
    required void Function(String) onSelected,
  }) {
    final all = _allBusTypes(); // ALL + full set from DB

    // counts that respect other filters (except Bus type)
    final counts = <String, int>{};
    final base = _applyFiltersExceptBusType(_baseResults);
    for (final e in base) {
      final key = e.busType.toUpperCase();
      counts[key] = (counts[key] ?? 0) + 1;
    }
    counts['ALL'] = base.length;

    String q = '';
    List<String> filtered = all;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (ctx, setSt) {
            void apply(String s) {
              q = s;
              filtered = all
                  .where((e) => e.toLowerCase().contains(q.toLowerCase()))
                  .toList();
              setSt(() {});
            }

            return FractionallySizedBox(
              heightFactor: 0.82,
              child: SafeArea(
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: K.border,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Bus type', style: T.title),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        style: T.body,
                        cursorColor: K.red,
                        decoration: InputDecoration(
                          hintText: 'Search bus type',
                          hintStyle: T.body.copyWith(color: K.textMuted),
                          prefixIcon:
                          const Icon(Icons.search_rounded, color: K.red),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: K.border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: K.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: K.red),
                          ),
                        ),
                        onChanged: apply,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) =>
                        const Divider(height: 0, color: K.border),
                        itemBuilder: (_, i) {
                          final o = filtered[i];
                          final isSel =
                              o.toUpperCase() == selected.toUpperCase();
                          final isAll = o.toUpperCase() == 'ALL';
                          final count = counts[o.toUpperCase()] ?? 0;

                          return ListTile(
                            leading: isAll
                                ? null
                                : Icon(
                                _isAcType(o)
                                    ? Icons.ac_unit_rounded
                                    : Icons.mode_fan_off_rounded,
                                color: K.textMuted),
                            title: Text(_fullBusName(o), style: T.body),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('$count',
                                    style: T.body.copyWith(color: K.textMuted)),
                                const SizedBox(width: 12),
                                Icon(
                                  isSel
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked_rounded,
                                  color: isSel ? K.red : K.textMuted,
                                ),
                              ],
                            ),
                            onTap: () {
                              Navigator.pop(context);
                              onSelected(o);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  List<String> _allBusTypes() {
    final set = <String>{};
    for (final r in _rules) {
      final bt = r.busType.trim();
      if (bt.isNotEmpty) set.add(bt.toUpperCase());
    }
    final list = set.toList()..sort();
    list.insert(0, 'ALL');
    return list;
  }

  /* --------------------------- Departure time sheet ------------------------ */

  void _showDepartureTimeSheet(BuildContext context) {
    final baseForCounts = _applyFiltersExceptBusType(_baseResults);
    final counts = _countByWindow(baseForCounts);

    Widget tile({
      required IconData icon,
      required String range,
      required String label,
      required _DepWindow value,
    }) {
      final selected = _depWindow == value;
      final count = counts[value] ?? 0;
      return ListTile(
        leading: Icon(icon, color: K.text),
        title: Text(range, style: T.body),
        subtitle: Text(label, style: T.smallMuted),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$count', style: T.body),
            const SizedBox(width: 10),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected ? K.red : K.textMuted,
            ),
          ],
        ),
        onTap: () {
          setState(() {
            _depWindow =
            selected ? _DepWindow.any : value; // toggle off if tapped again
          });
          Navigator.pop(context);
        },
      );
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Departure time', style: T.title),
              const SizedBox(height: 8),
              tile(
                  icon: Icons.wb_twilight_rounded,
                  range: '06:00–12:00',
                  label: 'Morning',
                  value: _DepWindow.morning),
              tile(
                  icon: Icons.wb_sunny_rounded,
                  range: '12:00–18:00',
                  label: 'Afternoon',
                  value: _DepWindow.afternoon),
              tile(
                  icon: Icons.nightlight_rounded,
                  range: '18:00–24:00',
                  label: 'Evening',
                  value: _DepWindow.evening),
              tile(
                  icon: Icons.bedtime_rounded,
                  range: '00:00–06:00',
                  label: 'Night',
                  value: _DepWindow.night),
            ],
          ),
        ),
      ),
    );
  }

  /* --------------------------------- Util --------------------------------- */

  static String _fullBusName(String b) => _titleCase(b.trim());

  static String _depWindowLabel(_DepWindow w) {
    switch (w) {
      case _DepWindow.any:
        return 'Any time';
      case _DepWindow.morning:
        return 'Morning (06–12)';
      case _DepWindow.afternoon:
        return 'Afternoon (12–18)';
      case _DepWindow.evening:
        return 'Evening (18–24)';
      case _DepWindow.night:
        return 'Night (00–06)';
    }
  }

  static String _sortLabel(_SortKey k) {
    switch (k) {
      case _SortKey.dep:
        return 'Earliest Departure';
      case _SortKey.arr:
        return 'Earliest Arrival';
      case _SortKey.dur:
        return 'Shortest Duration';
      case _SortKey.price:
        return 'Lowest Price';
    }
  }

  static _SortKey _sortValue(String v) {
    final s = v.toLowerCase();
    if (s.startsWith('earliest departure')) return _SortKey.dep;
    if (s.startsWith('earliest arrival')) return _SortKey.arr;
    if (s.startsWith('shortest duration')) return _SortKey.dur;
    if (s.startsWith('lowest price')) return _SortKey.price;
    return _SortKey.dep;
  }

  void _showSortSheet(BuildContext context) {
    final options = const [
      'Earliest Departure',
      'Earliest Arrival',
      'Shortest Duration',
      'Lowest Price',
    ];
    _showOptionsSheet(
      context: context,
      title: 'Sort by',
      options: options,
      selected: _sortLabel(_sortKey),
      onSelected: (v) => setState(() => _sortKey = _sortValue(v)),
    );
  }

  static bool _validHHmm(String s) => RegExp(r'^\d{2}:\d{2}$').hasMatch(s);
  static int _toMinutes(String hhmm) {
    final p = hhmm.split(':');
    final h = int.tryParse(p[0]) ?? 0;
    final m = int.tryParse(p[1]) ?? 0;
    return h * 60 + m;
  }

  static int _diffMinutes(String dep, String arr) {
    final d = _toMinutes(dep);
    final a = _toMinutes(arr);
    return (a >= d) ? (a - d) : (a + 24 * 60 - d);
  }

  static String _normHHmm(String s) {
    if (_validHHmm(s)) return s;
    return s.trim();
  }

  static String _guess24(String timeLabel) {
    return _EmbeddedSqlParser.to24(timeLabel);
  }

  static List<_Stop> _sliceForward(List<_Stop> stops,
      {required String from, required String to}) {
    if (stops.isEmpty) return const [];
    final idxFrom = stops.indexWhere((s) => s.name.contains(from));
    final idxTo = stops.lastIndexWhere((s) => s.name.contains(to));
    if (idxFrom == -1 || idxTo == -1) return const [];
    if (idxFrom <= idxTo) {
      return stops.sublist(idxFrom, idxTo + 1);
    } else {
      final slice = stops.sublist(idxTo, idxFrom + 1).reversed.toList();
      return slice;
    }
  }

  static String _titleCase(String s) {
    final low = s.toLowerCase();
    return low.split(' ').map((w) {
      if (w.isEmpty) return w;
      return w[0].toUpperCase() + w.substring(1);
    }).join(' ');
  }

  void _showOptionsSheet({
    required BuildContext context,
    required String title,
    required List<String> options,
    required String selected,
    required void Function(String) onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: T.title),
              const SizedBox(height: 8),
              ...options.map((o) {
                final isSel = o == selected;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(o, style: T.body),
                  trailing: isSel
                      ? const Icon(Icons.check_circle_rounded, color: K.red)
                      : const Icon(Icons.radio_button_unchecked_rounded,
                      color: K.textMuted),
                  onTap: () {
                    Navigator.pop(context);
                    onSelected(o);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

/* -------------------------------- Card model ------------------------------ */

class _CardModel {
  final String id; // service id/_ID
  final String fareId;
  final String tripName;
  final String busType;
  final String origin;
  final String destination;
  final String dep; // HH:mm
  final String arr; // if derived
  final String dur; // if derived
  final String price; // "₹xxx" or "—"

  _CardModel({
    required this.id,
    required this.fareId,
    required this.tripName,
    required this.busType,
    required this.origin,
    required this.destination,
    required this.dep,
    required this.arr,
    required this.dur,
    required this.price,
  });
}

/* --------------------------------- Pieces -------------------------------- */

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: K.card,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: K.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: K.textMuted),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: T.chip,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickTogglePill extends StatelessWidget {
  const _QuickTogglePill({
    required this.selected,
    required this.label,
    required this.idleIcon,
    required this.onTap,
  });

  final bool selected;
  final String label;
  final IconData idleIcon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? K.red : K.card,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: selected ? K.red : K.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selected ? Icons.close_rounded : idleIcon,
                size: 16,
                color: selected ? Colors.white : K.textMuted,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: selected ? Colors.white : K.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.r, required this.onTap});
  final _CardModel r;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: K.card,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            // Removed red border per feedback; use neutral border
            border: Border.all(color: K.border, width: 1.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Times + Fare
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Text(r.dep, style: T.time),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward_rounded,
                            size: 18, color: K.textMuted),
                        const SizedBox(width: 8),
                        Text(r.arr, style: T.time),
                        const SizedBox(width: 10),
                        Text(r.dur, style: T.smallMuted),
                      ],
                    ),
                  ),
                  Text(r.price, style: T.fare, overflow: TextOverflow.ellipsis),
                ],
              ),
              const SizedBox(height: 10),
              // Trip title
              Text(
                r.tripName,
                style: T.title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              // Bus type chip
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: K.pill, borderRadius: BorderRadius.circular(999)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _SearchResultsPageState._isAcType(r.busType)
                          ? Icons.ac_unit_rounded
                          : Icons.mode_fan_off_rounded,
                      size: 14,
                      color: K.textMuted,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _SearchResultsPageState._fullBusName(r.busType),
                      style: T.smallMuted.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* -------- Continuous timeline row: centered dot + seamless connectors ----- */
class _RouteRow extends StatelessWidget {
  const _RouteRow({
    required this.isFirst,
    required this.isLast,
    required this.name,
    required this.timeLabel,
    required this.highlight, // highlight searched source/destination
  });

  final bool isFirst;
  final bool isLast;
  final String name;
  final String timeLabel;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    // Prefer 24h if we can parse it, fall back to label, else "—"
    final parsed24 = _EmbeddedSqlParser.to24(timeLabel);
    final timeToShow = (parsed24.isNotEmpty ? parsed24 : timeLabel).isNotEmpty
        ? (parsed24.isNotEmpty ? parsed24 : timeLabel)
        : '—';

    return IntrinsicHeight(
      // gives the center column a definite height
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left time column (centered to align with dot)
          SizedBox(
            width: 56,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                timeToShow,
                textAlign: TextAlign.right,
                style: T.time.copyWith(fontSize: 16),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Middle: constant x-position, centered dot.
          SizedBox(
            width: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    width: 2,
                    color: isFirst ? Colors.transparent : K.border,
                  ),
                ),
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: highlight ? K.red : K.textMuted,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 2,
                    color: isLast ? Colors.transparent : K.border,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // Right label (searched endpoints highlighted)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                name,
                style: T.body.copyWith(
                  fontWeight: FontWeight.w800,
                  color: highlight ? K.red : K.text,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ------------------------------ Pulse Skeleton ----------------------------- */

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
          itemBuilder: (_, i) => Opacity(
            opacity: _alpha.value,
            child: _skeletonCard(),
          ),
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
          color: K.skeleton,
          borderRadius: BorderRadius.circular(6),
        ),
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
          Row(
            children: [
              _skeletonLine(h: 16, w: 60),
              const SizedBox(width: 12),
              _skeletonLine(h: 10, w: 40),
              const Spacer(),
              _skeletonLine(h: 16, w: 50),
            ],
          ),
          const SizedBox(height: 12),
          _skeletonLine(h: 16, w: 260),
          const SizedBox(height: 8),
          _skeletonLine(h: 14, w: 120),
          const SizedBox(height: 8),
          _skeletonLine(h: 12, w: 280),
        ],
      ),
    );
  }
}

/* -------------------------------- States --------------------------------- */

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Show brand logo per feedback
            Image.network(
              kLogoUrl,
              width: 120,
              height: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 12),
            const Text('No buses found', style: T.title),
          ],
        ),
      ),
    );
  }
}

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
            Text(msg, style: T.title, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            const Text('Please verify the XML asset and try again.',
                style: T.smallMuted, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _RouteNotFound extends StatelessWidget {
  const _RouteNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Route segment not found for this selection.',
          style: T.smallMuted,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

/* --------------------------------- Enums --------------------------------- */

enum _DepWindow { any, morning, afternoon, evening, night }
enum _SortKey { dep, arr, dur, price }
