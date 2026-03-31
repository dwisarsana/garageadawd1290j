import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';

class LayoutGridEditor extends StatelessWidget {
  final double density;
  final double efficiency;
  final ValueChanged<double> onDensityChanged;
  final ValueChanged<double> onEfficiencyChanged;

  const LayoutGridEditor({
    super.key,
    required this.density,
    required this.efficiency,
    required this.onDensityChanged,
    required this.onEfficiencyChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Layout Optimization',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 20),
          _buildSlider('Spacing Density', density, onDensityChanged),
          const SizedBox(height: 16),
          _buildSlider('Storage Efficiency', efficiency, onEfficiencyChanged),
        ],
      ),
    );
  }

  Widget _buildSlider(String label, double value, ValueChanged<double> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(color: AppColors.textDim, fontSize: 14),
            ),
            Text(
              '${(value * 100).toInt()}%',
              style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        CupertinoSlider(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.accent,
        ),
      ],
    );
  }
}
