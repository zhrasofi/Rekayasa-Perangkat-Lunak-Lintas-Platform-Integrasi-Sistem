
import 'package:flutter/material.dart';
import '../shared/theme.dart';

class ControlCard extends StatelessWidget {
  final bool isOn;
  final double brightness;
  final VoidCallback onToggle;
  final ValueChanged<double> onBrightnessChanged;

  const ControlCard({
    super.key,
    required this.isOn,
    required this.brightness,
    required this.onToggle,
    required this.onBrightnessChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(
          left: BorderSide(
            color: isOn ? AppColors.warning : Colors.grey.shade300,
            width: 8,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LIGHT CONTROL',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 16),

          // Indikator visual lampu
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isOn
                  ? const Color(0xFFFFFBEB)
                  : const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isOn
                    ? AppColors.warning
                    : Colors.grey.shade300,
              ),
            ),

            child: Column(
              children: [
                Icon(
                  Icons.lightbulb,
                  size: 48,
                  color: isOn
                      ? AppColors.warning
                      : Colors.grey,
                ),

                const SizedBox(height: 8),

                Text(
                  isOn ? 'LIGHT ON' : 'LIGHT OFF',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: isOn
                        ? AppColors.warning
                        : Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'Brightness: ${isOn ? brightness.round() : 0}%',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.blueGrey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Pengaturan brightness
          Text(
            'Atur Kecerahan: ${brightness.round()}%',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          Slider(
            value: brightness,
            min: 0,
            max: 100,
            activeColor: AppColors.warning,
            onChanged: onBrightnessChanged,
          ),

          const SizedBox(height: 8),

          // Tombol ON/OFF
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onToggle,
              style: ElevatedButton.styleFrom(
                backgroundColor: isOn
                    ? Colors.grey.shade700
                    : AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                isOn ? 'TURN OFF' : 'TURN ON',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}