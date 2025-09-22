import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _TO = '';
  String get TO => _TO;
  set TO(String value) {
    _TO = value;
  }

  String _FROM = '';
  String get FROM => _FROM;
  set FROM(String value) {
    _FROM = value;
  }

  String _BUS = '';
  String get BUS => _BUS;
  set BUS(String value) {
    _BUS = value;
  }
}
