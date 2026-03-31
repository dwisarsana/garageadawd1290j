import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../mock/mock_data.dart';

class WallSystemSelector extends StatelessWidget {
  final String selectedWall;
  final ValueChanged<String> onSelected;

  const WallSystemSelector({
    super.key,
    required this.selectedWall,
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
            'Wall System',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
        ),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: MockData.wallSystems.length,
            itemBuilder: (context, index) {
              final wall = MockData.wallSystems[index];
              final isSelected = wall == selectedWall;
              return GestureDetector(
                onTap: () => onSelected(wall),
                child: Container(
                  width: 170,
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
                      wall,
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
