import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/garage_project_model.dart';
import '../theme/app_theme.dart';
import '../services/garage_provider.dart';

class HistoryDetailScreen extends StatelessWidget {
  final GarageProject project;

  const HistoryDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(project.style),
        backgroundColor: AppColors.background.withOpacity(0.5),
        border: null,
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(20),
                children: [
                  _buildPreview(),
                  const SizedBox(height: 24),
                  _buildSpecs(),
                  const SizedBox(height: 24),
                  _buildMetrics(),
                  const SizedBox(height: 32),
                  _buildDeleteButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreview() {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.secondarySurface),
        gradient: const LinearGradient(
          colors: [AppColors.secondarySurface, AppColors.surface],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: const Center(child: Icon(CupertinoIcons.photo, size: 64, color: AppColors.textDim)),
    );
  }

  Widget _buildSpecs() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('DESIGN SPECS', style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
        const SizedBox(height: 16),
        _specRow('Floor', project.floorMaterial),
        _specRow('Wall System', project.wallSystem),
        _specRow('Storage', project.toolStorage),
        _specRow('Lighting', project.lightingSetup),
        _specRow('Date', DateFormat('MMM d, yyyy').format(project.createdAt)),
      ],
    );
  }

  Widget _specRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textDim, fontSize: 14)),
          Text(value, style: const TextStyle(color: AppColors.text, fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildMetrics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('METRICS', style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _metricItem('Efficiency', project.efficiencyScore),
            _metricItem('Layout', project.layoutOptimization),
            _metricItem('Functional', project.functionalScore),
          ],
        ),
      ],
    );
  }

  Widget _metricItem(String label, double value) {
    return Column(
      children: [
        Text('${value.toInt()}%', style: const TextStyle(color: AppColors.text, fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: AppColors.textDim, fontSize: 10)),
      ],
    );
  }

  Widget _buildDeleteButton(BuildContext context) {
    return CupertinoButton(
      color: CupertinoColors.destructiveRed.withOpacity(0.1),
      borderRadius: BorderRadius.circular(16),
      onPressed: () {
        showCupertinoDialog(
          context: context,
          builder: (context) => CupertinoAlertDialog(
            title: const Text('Delete Design?'),
            content: const Text('This action cannot be undone.'),
            actions: [
              CupertinoDialogAction(
                child: const Text('Cancel'),
                onPressed: () => Navigator.pop(context),
              ),
              CupertinoDialogAction(
                isDestructiveAction: true,
                onPressed: () {
                  Provider.of<GarageProvider>(context, listen: false).deleteProject(project.id);
                  Navigator.pop(context); // close dialog
                  Navigator.pop(context); // close detail screen
                },
                child: const Text('Delete'),
              ),
            ],
          ),
        );
      },
      child: const Text('Delete Design', style: TextStyle(color: CupertinoColors.destructiveRed, fontWeight: FontWeight.w600)),
    );
  }
}
