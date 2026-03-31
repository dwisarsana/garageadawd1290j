import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'services/garage_provider.dart';
import 'screens/home_screen.dart';
import 'screens/production_screen.dart';
import 'screens/history_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => GarageProvider(),
      child: const GarageRoomAIApp(),
    ),
  );
}

class GarageRoomAIApp extends StatelessWidget {
  const GarageRoomAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Garage Room AI',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const MainTabScaffold(),
    );
  }
}

class MainTabScaffold extends StatefulWidget {
  const MainTabScaffold({super.key});

  @override
  State<MainTabScaffold> createState() => _MainTabScaffoldState();
}

class _MainTabScaffoldState extends State<MainTabScaffold> {
  late final CupertinoTabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CupertinoTabController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GarageProvider>(context);

    // Sync provider tab index to controller if changed externally
    if (_controller.index != provider.currentTabIndex) {
      _controller.index = provider.currentTabIndex;
    }

    return CupertinoTabScaffold(
      controller: _controller,
      tabBar: CupertinoTabBar(
        onTap: (index) => provider.setTabIndex(index),
        backgroundColor: AppColors.surface.withOpacity(0.8),
        activeColor: AppColors.accent,
        inactiveColor: AppColors.textDim,
        items: const [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.house_fill), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.plus_circle_fill), label: 'Create'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.clock_fill), label: 'History'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings_solid), label: 'Settings'),
        ],
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0:
            return CupertinoTabView(builder: (context) => const HomeScreen());
          case 1:
            return CupertinoTabView(builder: (context) => const ProductionScreen());
          case 2:
            return CupertinoTabView(builder: (context) => const HistoryScreen());
          case 3:
            return CupertinoTabView(builder: (context) => const SettingsScreen());
          default:
            return CupertinoTabView(builder: (context) => const HomeScreen());
        }
      },
    );
  }
}
