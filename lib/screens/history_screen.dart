import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../services/garage_provider.dart';
import '../theme/app_theme.dart';
import '../models/garage_project_model.dart';
import 'history_detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Garage History'),
            backgroundColor: AppColors.background.withOpacity(0.8),
            border: null,
          ),
          Consumer<GarageProvider>(
            builder: (context, provider, child) {
              if (provider.projects.isEmpty) {
                return const SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(CupertinoIcons.clock, size: 64, color: AppColors.textDim),
                        SizedBox(height: 16),
                        Text('No history available', style: TextStyle(color: AppColors.textDim)),
                      ],
                    ),
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final project = provider.projects[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildHistoryCard(context, project, provider),
                      );
                    },
                    childCount: provider.projects.length,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(BuildContext context, GarageProject project, GarageProvider provider) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          CupertinoPageRoute(builder: (context) => HistoryDetailScreen(project: project)),
        );
      },
      child: Dismissible(
        key: Key(project.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: CupertinoColors.destructiveRed,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(CupertinoIcons.delete, color: CupertinoColors.white),
        ),
        onDismissed: (_) => provider.deleteProject(project.id),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.secondarySurface),
          ),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.secondarySurface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(CupertinoIcons.photo, color: AppColors.textDim),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.style,
                      style: const TextStyle(color: AppColors.text, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('MMM d, yyyy • HH:mm').format(project.createdAt),
                      style: const TextStyle(color: AppColors.textDim, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _buildSmallBadge('${project.efficiencyScore.toInt()}%', 'EFF'),
                        const SizedBox(width: 8),
                        _buildSmallBadge('${project.functionalScore.toInt()}%', 'FUNC'),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(CupertinoIcons.chevron_right, color: AppColors.textDim, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSmallBadge(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.secondarySurface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(value, style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 10)),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: AppColors.textDim, fontSize: 8, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
