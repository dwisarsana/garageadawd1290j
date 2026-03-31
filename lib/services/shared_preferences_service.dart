import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/garage_project_model.dart';

class SharedPreferencesService {
  static const String _projectsKey = 'garage_projects';
  static const String _lastProjectKey = 'garage_last_project';
  static const String _appearanceModeKey = 'appearance_mode';
  static const String _animationModeKey = 'animation_mode';
  static const String _hapticFeedbackKey = 'haptic_feedback';

  Future<void> saveProject(GarageProject project) async {
    final prefs = await SharedPreferences.getInstance();
    final projects = await getProjects();
    projects.insert(0, project);
    await prefs.setString(_projectsKey, jsonEncode(projects.map((p) => p.toJson()).toList()));
    await prefs.setString(_lastProjectKey, jsonEncode(project.toJson()));
  }

  Future<List<GarageProject>> getProjects() async {
    final prefs = await SharedPreferences.getInstance();
    final projectsJson = prefs.getString(_projectsKey);
    if (projectsJson == null) return [];
    final List<dynamic> decoded = jsonDecode(projectsJson);
    return decoded.map((item) => GarageProject.fromJson(item)).toList();
  }

  Future<GarageProject?> getLastProject() async {
    final prefs = await SharedPreferences.getInstance();
    final projectJson = prefs.getString(_lastProjectKey);
    if (projectJson == null) return null;
    return GarageProject.fromJson(jsonDecode(projectJson));
  }

  Future<void> deleteProject(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final projects = await getProjects();
    projects.removeWhere((p) => p.id == id);
    await prefs.setString(_projectsKey, jsonEncode(projects.map((p) => p.toJson()).toList()));
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<void> setAppearanceMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_appearanceModeKey, mode);
  }

  Future<String> getAppearanceMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_appearanceModeKey) ?? 'Industrial Dark';
  }

  Future<void> setAnimationMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_animationModeKey, mode);
  }

  Future<String> getAnimationMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_animationModeKey) ?? 'Balanced';
  }

  Future<void> setHapticFeedback(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hapticFeedbackKey, enabled);
  }

  Future<bool> getHapticFeedback() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hapticFeedbackKey) ?? true;
  }
}
