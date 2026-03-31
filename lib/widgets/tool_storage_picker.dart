import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../mock/mock_data.dart';

class ToolStoragePicker extends StatelessWidget {
  final String selectedStorage;
  final ValueChanged<String> onSelected;

  const ToolStoragePicker({
    super.key,
    required this.selectedStorage,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            'Tool Storage',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: MockData.toolStorages.length,
            itemBuilder: (context, index) {
              final storage = MockData.toolStorages[index];
              final isSelected = storage == selectedStorage;
              return GestureDetector(
                onTap: () => onSelected(storage),
                child: Container(
                  width: 160,
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.accent.withOpacity(0.2) : AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? AppColors.accent : AppColors.secondarySurface,
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      storage,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? AppColors.accent : AppColors.text,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
