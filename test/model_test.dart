import 'package:flutter_test/flutter_test.dart';
import 'package:garage_room_ai/models/garage_project_model.dart';

void main() {
  group('GarageProject Model Tests', () {
    test('GarageProject should correctly convert to and from JSON', () {
      final project = GarageProject(
        title: 'Test Garage',
        style: 'Luxury Car Garage',
        floorMaterial: 'Epoxy Floor',
        wallSystem: 'Painted Concrete',
        toolStorage: 'Cabinet Storage',
        lightingSetup: 'LED Strip Lighting',
        efficiencyScore: 90,
        layoutOptimization: 85,
        visualCleanliness: 95,
        functionalScore: 88,
      );

      final json = project.toJson();
      final fromJson = GarageProject.fromJson(json);

      expect(fromJson.id, project.id);
      expect(fromJson.title, project.title);
      expect(fromJson.style, project.style);
      expect(fromJson.efficiencyScore, project.efficiencyScore);
    });
  });
}
