
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/sensor_provider.dart';
import 'shared/theme.dart';
import 'widgets/status_card.dart';
import 'widgets/control_card.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SensorProvider(),
      child: const MyApp(),
    ),
  );
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DashboardScreen(),
    );
  }
}

// Halaman Dashboard Sensor
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();

    // Login dan mengambil data API
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<SensorProvider>();

      try {
        await provider.login();
        await provider.fetchAndSyncData();
      } catch (error) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal melakukan login: $error'),
            backgroundColor: Colors.red,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final sensorProvider = context.watch<SensorProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('SENSOR MONITORING'),
        actions: [
          IconButton(
            onPressed: sensorProvider.isLoading
                ? null
                : () {
                    context
                        .read<SensorProvider>()
                        .fetchAndSyncData();
                  },
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh data',
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // Header dashboard
          const Text(
            'SMART IOT DASHBOARD',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Monitoring Sensor & Device Control',
            style: TextStyle(
              color: Colors.blueGrey,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 20),

          // Loading indicator
          if (sensorProvider.isLoading)
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: LinearProgressIndicator(),
            ),

          // Pesan error
          if (sensorProvider.errorMessage != null)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                sensorProvider.errorMessage!,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

          // Daftar sensor
          ...sensorProvider.sensors.map(
            (sensor) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: StatusCard(
                label: sensor.name,
                value: sensor.value,
                unit: sensor.unit,
                status: sensor.state,
              ),
            ),
          ),

          // Pesan jika sensor kosong
          if (!sensorProvider.isLoading &&
              sensorProvider.sensors.isEmpty &&
              sensorProvider.errorMessage == null)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Belum ada data sensor.',
                textAlign: TextAlign.center,
              ),
            ),

          const SizedBox(height: 12),

          // Tombol simulasi overheat S1
          ElevatedButton.icon(
            onPressed: sensorProvider.sensors
                    .any((sensor) => sensor.id == 'S1')
                ? () {
                    context.read<SensorProvider>().updateTemperature(
                      sensorId: 'S1',
                      newValue: 88.2,
                      newState: 'DANGER',
                    );
                  }
                : null,
            icon: const Icon(Icons.thermostat),
            label: const Text('SIMULASI OVERHEAT S1'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),

          const SizedBox(height: 24),

          // Kontrol lampu
          ControlCard(
            isOn: sensorProvider.isLightOn,
            brightness: sensorProvider.brightness,

            onToggle: () {
              context.read<SensorProvider>().toggleLight();
            },

            onBrightnessChanged: (value) {
              context.read<SensorProvider>().setBrightness(value);
            },
          ),

          const SizedBox(height: 20),

          // Refresh data API
          OutlinedButton.icon(
            onPressed: sensorProvider.isLoading
                ? null
                : () {
                    context
                        .read<SensorProvider>()
                        .fetchAndSyncData();
                  },
            icon: const Icon(Icons.sync),
            label: const Text('REFRESH DARI API'),
          ),

          const SizedBox(height: 20),

          // Footer
          const Center(
            child: Text(
              'SensorNodes Controller • Modul 5',
              style: TextStyle(
                fontSize: 10,
                color: Colors.blueGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}