import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/garage_provider.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Settings'),
            backgroundColor: AppColors.background.withOpacity(0.8),
            border: null,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('APPEARANCE'),
                  const SizedBox(height: 12),
                  _buildAppearanceSelector(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader('MOTION'),
                  const SizedBox(height: 12),
                  _buildAnimationSelector(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader('PREFERENCES'),
                  const SizedBox(height: 12),
                  _buildHapticToggle(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader('DATA MANAGEMENT'),
                  const SizedBox(height: 12),
                  _buildResetDataButton(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader('ABOUT'),
                  const SizedBox(height: 12),
                  _buildAboutInfo(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1),
    );
  }

  Widget _buildAppearanceSelector(BuildContext context) {
    final provider = Provider.of<GarageProvider>(context);
    final modes = ['Industrial Dark', 'Clean Garage', 'Minimal Steel'];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondarySurface),
      ),
      child: Column(
        children: modes.map((mode) {
          final isSelected = provider.appearanceMode == mode;
          final isLast = mode == modes.last;
          return GestureDetector(
            onTap: () => provider.setAppearanceMode(mode),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: isLast ? null : const Border(bottom: BorderSide(color: AppColors.secondarySurface)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(mode, style: TextStyle(color: isSelected ? AppColors.accent : AppColors.text, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                  if (isSelected) const Icon(CupertinoIcons.checkmark_alt, color: AppColors.accent, size: 20),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAnimationSelector(BuildContext context) {
    final provider = Provider.of<GarageProvider>(context);
    final modes = ['Subtle', 'Balanced', 'Dynamic'];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondarySurface),
      ),
      child: Column(
        children: modes.map((mode) {
          final isSelected = provider.animationMode == mode;
          final isLast = mode == modes.last;
          return GestureDetector(
            onTap: () => provider.setAnimationMode(mode),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: isLast ? null : const Border(bottom: BorderSide(color: AppColors.secondarySurface)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(mode, style: TextStyle(color: isSelected ? AppColors.accent : AppColors.text, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                  if (isSelected) const Icon(CupertinoIcons.checkmark_alt, color: AppColors.accent, size: 20),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildHapticToggle(BuildContext context) {
    final provider = Provider.of<GarageProvider>(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondarySurface),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Haptic Feedback', style: TextStyle(color: AppColors.text)),
          CupertinoSwitch(
            value: provider.hapticEnabled,
            activeColor: AppColors.accent,
            onChanged: (val) => provider.setHapticEnabled(val),
          ),
        ],
      ),
    );
  }

  Widget _buildResetDataButton(BuildContext context) {
    return Container(
      width: double.infinity,
      child: CupertinoButton(
        color: CupertinoColors.destructiveRed.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        onPressed: () {
          showCupertinoDialog(
            context: context,
            builder: (context) => CupertinoAlertDialog(
              title: const Text('Reset All Data?'),
              content: const Text('This will clear all your saved garage designs and settings.'),
              actions: [
                CupertinoDialogAction(
                  child: const Text('Cancel'),
                  onPressed: () => Navigator.pop(context),
                ),
                CupertinoDialogAction(
                  isDestructiveAction: true,
                  onPressed: () {
                    Provider.of<GarageProvider>(context, listen: false).resetAll();
                    Navigator.pop(context);
                  },
                  child: const Text('Reset'),
                ),
              ],
            ),
          );
        },
        child: const Text('Reset All Data', style: TextStyle(color: CupertinoColors.destructiveRed, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildAboutInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondarySurface),
      ),
      child: const Column(
        children: [
          Text('Garage Room AI', style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 18)),
          SizedBox(height: 4),
          Text('Industrial Garage Design Studio', style: TextStyle(color: AppColors.textDim, fontSize: 12)),
          SizedBox(height: 16),
          Text('Version 1.0.0', style: TextStyle(color: AppColors.textDim, fontSize: 14)),
        ],
      ),
    );
  }
}
