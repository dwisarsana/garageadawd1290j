import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../models/garage_project_model.dart';
import '../services/garage_provider.dart';
import '../theme/app_theme.dart';

class ResultScreen extends StatelessWidget {
  final GarageProject project;

  const ResultScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildAppBar(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildMainPreview(),
                      const SizedBox(height: 32),
                      _buildDesignDetails(),
                      const SizedBox(height: 32),
                      _buildMetricsGrid(),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
          _buildBottomActions(context),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return CupertinoSliverNavigationBar(
      largeTitle: const Text('Design Result'),
      backgroundColor: AppColors.background.withOpacity(0.8),
      border: null,
      trailing: CupertinoButton(
        padding: EdgeInsets.zero,
        child: const Icon(CupertinoIcons.share, color: AppColors.accent),
        onPressed: () {},
      ),
    );
  }

  Widget _buildMainPreview() {
    return Container(
      height: 350,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.secondarySurface),
        gradient: const LinearGradient(
          colors: [AppColors.secondarySurface, AppColors.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'AI GENERATED',
                style: TextStyle(color: AppColors.background, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesignDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('DESIGN SPECIFICATIONS', style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
        const SizedBox(height: 16),
        _detailItem(CupertinoIcons.gear_alt_fill, 'Style', project.style),
        _detailItem(CupertinoIcons.square_grid_2x2_fill, 'Flooring', project.floorMaterial),
        _detailItem(CupertinoIcons.hammer_fill, 'Storage', project.toolStorage),
        _detailItem(CupertinoIcons.lightbulb_fill, 'Lighting', project.lightingSetup),
      ],
    );
  }

  Widget _detailItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.secondarySurface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.text, size: 18),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: AppColors.textDim, fontSize: 12)),
              Text(value, style: const TextStyle(color: AppColors.text, fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('PERFORMANCE ANALYSIS', style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            _metricCard('Efficiency', project.efficiencyScore),
            _metricCard('Optimization', project.layoutOptimization),
            _metricCard('Cleanliness', project.visualCleanliness),
            _metricCard('Functionality', project.functionalScore),
          ],
        ),
      ],
    );
  }

  Widget _metricCard(String label, double value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondarySurface),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textDim, fontSize: 12)),
          const SizedBox(height: 4),
          Text('${value.toInt()}%', style: const TextStyle(color: AppColors.text, fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.background.withOpacity(0), AppColors.background],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: CupertinoButton(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(16),
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  Provider.of<GarageProvider>(context, listen: false).setTabIndex(0);
                },
                child: const Text('Back to Home', style: TextStyle(color: AppColors.background, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
