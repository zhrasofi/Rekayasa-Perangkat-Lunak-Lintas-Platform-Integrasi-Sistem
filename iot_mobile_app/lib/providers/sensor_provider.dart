
import 'package:flutter/material.dart';
import '../services/api_service.dart';

// Model untuk menampung data sensor
class Sensor {
  final String id;
  final String name;
  final double value;
  final String unit;
  final String state;

  Sensor({
    required this.id,
    required this.name,
    required this.value,
    required this.unit,
    required this.state,
  });

  // Mengubah data JSON menjadi objek Sensor
  factory Sensor.fromJson(Map<String, dynamic> json) {
    final String id = json['id']?.toString() ?? '-';
    final String rawState = json['st']?.toString() ?? 'UNKNOWN';

    return Sensor(
      id: id,
      name: json['name']?.toString() ?? id,
      value: (json['v'] as num?)?.toDouble() ?? 0.0,
      unit: json['u']?.toString() ?? '',
      state: rawState == 'WARN' ? 'WARNING' : rawState,
    );
  }

  // Membuat salinan sensor dengan nilai yang diperbarui
  Sensor copyWith({
    double? value,
    String? state,
  }) {
    return Sensor(
      id: id,
      name: name,
      value: value ?? this.value,
      unit: unit,
      state: state ?? this.state,
    );
  }
}

// Provider untuk mengelola data sensor dan kontrol lampu
class SensorProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  // Data sensor
  List<Sensor> _sensors = [];

  // Status loading
  bool _isLoading = false;

  // Pesan error
  String? _errorMessage;

  // State kontrol lampu
  bool _isLightOn = false;
  double _brightness = 75;

  // Getter data sensor
  List<Sensor> get sensors => _sensors;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Getter kontrol lampu
  bool get isLightOn => _isLightOn;
  double get brightness => _brightness;

  // Fungsi Login
  Future<void> login() async {
    await _apiService.login('admin', 'password123');
  }

  // Mengambil dan memperbarui data sensor dari API
  Future<void> fetchAndSyncData() async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final data = await _apiService.fetchMobileDashboard();

      _sensors = data.map((json) {
        return Sensor.fromJson(json);
      }).toList();

    } catch (error) {
      _errorMessage = error.toString();

    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Simulasi perubahan suhu sensor S1 menjadi overheat
  void updateTemperature({
    String sensorId = 'S1',
    double newValue = 88.2,
    String newState = 'DANGER',
  }) {
    final index = _sensors.indexWhere(
      (sensor) => sensor.id == sensorId,
    );

    if (index == -1) return;

    _sensors[index] = _sensors[index].copyWith(
      value: newValue,
      state: newState,
    );

    notifyListeners();
  }

  // Mengubah kondisi lampu ON/OFF
  void toggleLight() {
    _isLightOn = !_isLightOn;

    notifyListeners();
  }

  // Mengatur tingkat kecerahan lampu
  void setBrightness(double value) {
    _brightness = value.clamp(0.0, 100.0).toDouble();

    notifyListeners();
  }
}