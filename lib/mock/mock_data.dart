import '../models/garage_project_model.dart';

class MockData {
  static final List<Map<String, String>> garageStyles = [
    {'id': 'luxury', 'name': 'Luxury Car Garage', 'icon': '🏎️'},
    {'id': 'workshop', 'name': 'Industrial Workshop', 'icon': '🧰'},
    {'id': 'minimal', 'name': 'Minimalist Garage', 'icon': '🖤'},
    {'id': 'showroom', 'name': 'Automotive Showroom', 'icon': '🏁'},
    {'id': 'smart', 'name': 'Smart Garage Setup', 'icon': '📦'},
    {'id': 'motorcycle', 'name': 'Motorcycle Garage', 'icon': '🏍'},
    {'id': 'mechanic', 'name': 'Mechanic Garage', 'icon': '🔧'},
    {'id': 'modern', 'name': 'Modern Clean Garage', 'icon': '✨'},
  ];

  static final List<String> floorMaterials = [
    'Epoxy Floor',
    'Polished Concrete',
    'Polished Tile',
    'Rubber Flooring',
  ];

  static final List<String> wallSystems = [
    'Exposed Brick',
    'Metal Panels',
    'Painted Concrete',
    'Pegboard Tool Wall',
  ];

  static final List<String> toolStorages = [
    'Wall-mounted Tools',
    'Cabinet Storage',
    'Smart Modular Storage',
    'Open Rack System',
  ];

  static final List<String> lightingSetups = [
    'LED Strip Lighting',
    'Overhead Industrial Lights',
    'Spotlight System',
    'Smart Lighting',
  ];

  static final List<GarageProject> mockHistory = [
    GarageProject(
      title: 'The Industrial Cave',
      style: 'Industrial Workshop',
      floorMaterial: 'Polished Concrete',
      wallSystem: 'Exposed Brick',
      toolStorage: 'Wall-mounted Tools',
      lightingSetup: 'Overhead Industrial Lights',
      efficiencyScore: 88,
      layoutOptimization: 92,
      visualCleanliness: 85,
      functionalScore: 90,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    GarageProject(
      title: 'Minimalist Showroom',
      style: 'Minimalist Garage',
      floorMaterial: 'Epoxy Floor',
      wallSystem: 'Painted Concrete',
      toolStorage: 'Cabinet Storage',
      lightingSetup: 'LED Strip Lighting',
      efficiencyScore: 95,
      layoutOptimization: 88,
      visualCleanliness: 98,
      functionalScore: 85,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];
}
