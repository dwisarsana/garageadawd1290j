import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/garage_provider.dart';
import '../theme/app_theme.dart';
import '../mock/mock_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildHeroCard(context),
                  const SizedBox(height: 24),
                  _buildQuickActions(context),
                  const SizedBox(height: 32),
                  _buildInspirationCarousel(context),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Garage Studio',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
            color: AppColors.text,
          ),
        ),
        Text(
          'Design your perfect garage.',
          style: TextStyle(
            fontSize: 17,
            color: AppColors.textDim,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Consumer<GarageProvider>(
      builder: (context, provider, child) {
        final lastProject = provider.lastProject;
        if (lastProject == null) {
          return Container(
            height: 200,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.surface, AppColors.secondarySurface],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: AppColors.secondarySurface),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(CupertinoIcons.square_stack_3d_up, size: 48, color: AppColors.textDim),
                const SizedBox(height: 12),
                const Text(
                  'No designs yet',
                  style: TextStyle(color: AppColors.textDim, fontSize: 16),
                ),
                const SizedBox(height: 16),
                CupertinoButton(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(12),
                  onPressed: () {
                    Provider.of<GarageProvider>(context, listen: false).setTabIndex(1);
                  },
                  child: const Text('Start Designing', style: TextStyle(color: AppColors.background, fontWeight: FontWeight.bold)),
                )
              ],
            ),
          );
        }

        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.secondarySurface),
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('LAST PROJECT', style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  Text(
                    DateFormat('MMM d, yyyy').format(lastProject.createdAt),
                    style: const TextStyle(color: AppColors.textDim, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                lastProject.style,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.text),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildMetric('Efficiency', lastProject.efficiencyScore),
                  const SizedBox(width: 20),
                  _buildMetric('Functional', lastProject.functionalScore),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(16),
                  onPressed: () {
                    // Navigate to history or continue designing
                  },
                  child: const Text('Continue Designing', style: TextStyle(color: AppColors.background, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildMetric(String label, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textDim, fontSize: 12)),
        Text('${value.toInt()}%', style: const TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildQuickActionButton(
            context,
            'Create New',
            CupertinoIcons.plus_circle_fill,
            AppColors.accent,
            () {
               Provider.of<GarageProvider>(context, listen: false).setTabIndex(1);
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildQuickActionButton(
            context,
            'View History',
            CupertinoIcons.clock_fill,
            AppColors.secondarySurface,
            () {
               Provider.of<GarageProvider>(context, listen: false).setTabIndex(2);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionButton(BuildContext context, String label, IconData icon, Color color, VoidCallback onPressed) {
    bool isAccent = color == AppColors.accent;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Icon(icon, color: isAccent ? AppColors.background : AppColors.text, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isAccent ? AppColors.background : AppColors.text,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInspirationCarousel(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Inspiration Presets',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: MockData.garageStyles.length,
            itemBuilder: (context, index) {
              final style = MockData.garageStyles[index];
              return Container(
                width: 140,
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.secondarySurface),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(style['icon']!, style: const TextStyle(fontSize: 40)),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        style['name']!,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
